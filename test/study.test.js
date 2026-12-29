import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { test } from 'node:test';
import worker from '../src/worker.js';
import { isDiagramPath, needsDiagram } from '../public/diagrams.js';

const origin = 'http://localhost';

async function fixture(t, { seed = false, limit = 10, role = 'user' } = {}) {
  const sql = new DatabaseSync(':memory:');
  t.after(() => sql.close());
  const migrations = new URL('../migrations/', import.meta.url);
  for (const file of readdirSync(migrations).sort()) sql.exec(readFileSync(new URL(file, migrations), 'utf8'));
  if (!seed) sql.exec('DELETE FROM questions');
  sql.prepare('UPDATE study_settings SET max_questions = ? WHERE id = 1').run(limit);

  // Adapt SQLite to the D1 binding used by the Worker so the real queries run.
  const DB = {
    prepare(query) {
      const statement = sql.prepare(query);
      return { bind: (...args) => ({
        first: async () => statement.get(...args) ?? null,
        all: async () => ({ results: statement.all(...args) }),
        run: async () => ({ meta: statement.run(...args) }),
      }) };
    },
    batch: statements => Promise.all(statements.map(statement => statement.run())),
  };
  const diagrams = new Set(readdirSync(new URL('../public/figural/', import.meta.url)));
  const ASSETS = {
    fetch(request) {
      const path = new URL(request.url).pathname;
      return diagrams.has(path.slice('/figural/'.length))
        ? new Response(null, { headers: { 'Content-Type': 'image/png' } })
        : new Response(null, { status: 404 });
    },
  };
  const env = { DB, ASSETS, DEMO_MODE: '1' };
  const login = await worker.fetch(new Request(`${origin}/api/demo`, {
    method: 'POST', headers: { Origin: origin }, body: JSON.stringify({ role }),
  }), env);
  assert.equal(login.status, 200);
  const headers = { Origin: origin, Cookie: login.headers.get('Set-Cookie').split(';')[0] };

  async function request(path, input, status, method = 'POST') {
    const response = await worker.fetch(new Request(`${origin}/api${path}`, {
      headers, ...(input && { method, body: JSON.stringify(input) }),
    }), env);
    if (status) assert.equal(response.status, status, await response.clone().text());
    else assert.ok(response.ok, `${response.status} ${await response.clone().text()}`);
    return response.json();
  }
  return {
    sql, request,
    add(id, prompt, { topic = 'Berhitung', image = null } = {}) {
      sql.prepare(`INSERT INTO questions(id, category, topic, source, prompt, options, weights, explanation, image_path)
        VALUES (?, 'TIU', ?, '2026', ?, '["Satu","Dua","Tiga","Empat","Lima"]', '[5,0,0,0,0]', 'Pembahasan.', ?)`)
        .run(id, topic, prompt, image);
    },
    start: (topic, mode = 'study') => request('/attempts', { mode, category: 'TIU', topic }),
    finish: attempt => request(`/attempts/${attempt.id}/finish`, {}),
  };
}

const ids = attempt => new Set(attempt.items.map(item => item.id));

test('a study session collapses copied text and reused diagrams, while retaining separate diagrams', async t => {
  const { add, start, finish, request } = await fixture(t);
  add('a', 'Berapakah hasilnya?');
  add('b', 'BERAPAKAH   HASILNYA ?');
  add('c', 'Pilih panel berikutnya.', { image: '/figural/one.png' });
  add('d', 'Lanjutkan urutan panel.', { image: '/figural/one.png' });
  add('e', 'Pilih panel berikutnya.', { image: '/figural/two.png' });
  add('f', 'berapakah hasilnya?', { topic: 'Analitis' });
  const topics = await request('/topics');
  assert.equal(topics.find(topic => topic.topic === 'Berhitung').count, 3);
  assert.equal(topics.find(topic => topic.topic === 'Analitis').categoryCount, 3);
  const attempt = await finish(await start());
  assert.equal(attempt.size, 3);
  assert.deepEqual(new Set(attempt.items.flatMap(item => item.imagePath || [])),
    new Set(['/figural/one.png', '/figural/two.png']));
});

test('mixed practice uses unseen questions first, including after a topic session', async t => {
  const { add, start, finish } = await fixture(t, { limit: 2 });
  add('a', 'Soal pembuka satu.');
  add('b', 'Soal pembuka dua.');
  add('c', 'Soal baru tiga.', { topic: 'Analitis' });
  add('d', 'Soal baru empat.', { topic: 'Analitis' });
  const first = await finish(await start('Berhitung'));
  const second = await finish(await start());
  assert.deepEqual(ids(first), new Set(['a', 'b']));
  assert.deepEqual(ids(second), new Set(['c', 'd']));
  const third = await finish(await start());
  assert.deepEqual(ids(third), new Set(['a', 'b']));
});

test('concurrent starts consume different questions when enough unused questions exist', async t => {
  const { add, start, finish } = await fixture(t, { limit: 2 });
  for (const [id, prompt] of [['a', 'Utara'], ['b', 'Selatan'], ['c', 'Timur'], ['d', 'Barat']]) add(id, prompt);
  const sessions = await Promise.all([start(), start()]);
  const finished = await Promise.all(sessions.map(finish));
  assert.equal(new Set(finished.flatMap(attempt => [...ids(attempt)])).size, 4);
});

test('a partial set of unseen questions completes its round before older questions repeat', async t => {
  const { add, start, finish } = await fixture(t, { limit: 2 });
  add('a', 'Pembuka utara.', { topic: 'Analitis' });
  add('b', 'Pembuka selatan.', { topic: 'Analitis' });
  add('c', 'Pertanyaan terakhir.');
  await finish(await start('Analitis'));
  assert.deepEqual(ids(await finish(await start())), new Set(['c']));
  assert.deepEqual(ids(await finish(await start())), new Set(['a', 'b']));
  assert.deepEqual(ids(await finish(await start())), new Set(['c']));
});

test('the built-in quantitative comparison topic no longer repeats the five product-difference variants', async t => {
  const { start, finish } = await fixture(t, { seed: true });
  const attempt = await finish(await start('Perbandingan kuantitatif'));
  assert.equal(attempt.items.filter(item => /Berapa nilai P − Q\?/.test(item.prompt)).length, 1);
});

test('the curated built-in bank still starts a full CAT with 110 distinct items', async t => {
  const { start, finish } = await fixture(t, { seed: true });
  const attempt = await finish(await start(null, 'cat'));
  assert.equal(ids(attempt).size, 110);
  assert.deepEqual(['TWK', 'TIU', 'TKP'].map(category =>
    attempt.items.filter(item => item.category === category).length), [30, 35, 45]);
});

test('all modes persist the latest selection and hide scores until completion', async t => {
  const { request, finish } = await fixture(t, { seed: true });
  const topic = (await request('/topics')).find(item => item.category === 'TIU').topic;
  for (const config of [
    { mode: 'study', topic }, { mode: 'study' }, { mode: 'free' }, { mode: 'subtest' }, { mode: 'cat' },
  ]) {
    const attempt = await request('/attempts', { category: 'TIU', ...config });
    const path = '/attempts/' + attempt.id;
    if (config.mode === 'study') await request(path + '/open', { index: 0 });
    const choose = choice => request(path + '/answer', { index: 0, choice });
    const first = await choose(4);
    const changed = await choose(0);
    const resumed = await request(path);
    assert.equal(first.items[0].answer.choice, 4);
    assert.equal(resumed.items[0].answer.choice, 0);
    const activity = await request('/activity?view=history');
    const summary = [...activity.active, ...activity.practiceActive].find(item => item.id === attempt.id);
    for (const active of [first, changed, resumed, summary]) {
      assert.equal(active.answered, 1);
      assert.equal(active.total, undefined);
      assert.equal(active.scores, undefined);
      assert.equal(active.meetsThreshold, undefined);
      for (const item of active.items ?? []) {
        assert.equal(item.weights, undefined);
        assert.equal(item.explanation, undefined);
        assert.equal(item.answer?.points, undefined);
      }
    }
    const result = await finish(attempt);
    assert.equal(result.items[0].answer.choice, 0);
    assert.equal(result.total, result.items[0].weights[0]);
    assert.ok(result.items[0].explanation);
    assert.deepEqual((await choose(2)).items[0].answer, result.items[0].answer);
  }
});

test('subtests use the selected category, full quota and their own deadline', async t => {
  const { request, finish } = await fixture(t, { seed: true, limit: 1 });
  let firstTwk;
  for (const [category, size, minutes] of [['TWK', 30, 27], ['TIU', 35, 32], ['TKP', 45, 41]]) {
    const input = { mode: 'subtest', category };
    const attempt = await request('/attempts', input);
    assert.equal(attempt.size, size);
    assert.equal(attempt.deadline - attempt.started, minutes * 60_000);
    assert.equal(ids(attempt).size, size);
    assert.ok(attempt.items.every(item => item.category === category && !('weights' in item)));
    assert.equal((await request('/attempts', input)).id, attempt.id);
    const index = size - 1;
    await request(`/attempts/${attempt.id}/answer`, { index, choice: 0 });
    const changed = await request(`/attempts/${attempt.id}/answer`, { index, choice: 1 });
    assert.deepEqual(changed.items[index].answer, { choice: 1 });
    assert.equal(changed.total, undefined);
    const result = await finish(attempt);
    assert.equal(result.total, result.items[index].weights[1]);
    assert.equal(typeof result.items[index].explanation, 'string');
    if (category === 'TWK') firstTwk = ids(result);
  }
  const [secondTwk, topics] = await Promise.all([
    request('/attempts', { mode: 'subtest', category: 'TWK' }),
    request('/topics'),
  ]);
  assert.equal(secondTwk.size, 30);
  const twkCount = topics.find(topic => topic.category === 'TWK').categoryCount;
  assert.equal(new Set([...firstTwk, ...ids(secondTwk)]).size, Math.min(twkCount, 60));
  const activity = await request('/activity?view=history');
  assert.equal(activity.practiceRecent.filter(item => item.mode === 'subtest').length, 3);
  assert.equal(activity.stats.cats, 0);
  assert.equal(activity.stats.studies, 0);
});

test('an expired subtest rejects late answers and distinct active questions determine its minimum', async t => {
  const { sql, request } = await fixture(t, { seed: true });
  const input = { mode: 'subtest', category: 'TIU' };
  const attempt = await request('/attempts', input);
  const deadline = Date.now() - 1;
  sql.prepare('UPDATE attempts SET deadline = ? WHERE id = ?').run(deadline, attempt.id);
  const result = await request(`/attempts/${attempt.id}/answer`, { index: 0, choice: 0 });
  assert.equal(result.finished, deadline);
  assert.equal(result.answered, 0);

  sql.exec("UPDATE questions SET active = 0 WHERE category = 'TIU' AND id <> 'tiu-001'");
  sql.exec("INSERT INTO questions SELECT 'copied', category, topic, source, prompt, options, weights, explanation, active, created, reference_url, image_path FROM questions WHERE id = 'tiu-001'");
  const error = await request('/attempts', input, 409);
  assert.match(error.error, /35 soal aktif TIU.*tersedia 1\./);
});

test('free practice saves edits and reveals feedback only at the end', async t => {
  const { add, request, finish } = await fixture(t, { limit: 3 });
  add('a', 'Soal pertama.');
  add('b', 'Soal kedua.');
  add('c', 'Soal ketiga.');
  add('d', 'Soal kategori campuran.', { topic: 'Analitis' });
  const attempt = await request('/attempts', { mode: 'free', category: 'TIU', topic: 'Berhitung' });
  assert.equal(attempt.deadline, null);
  assert.deepEqual(ids(attempt), new Set(['a', 'b', 'c']));
  assert.ok(attempt.items.every(item => item.options.length === 5 && !('weights' in item)));

  const first = await request(`/attempts/${attempt.id}/answer`, { index: 2, choice: 1 });
  assert.equal(first.items[2].answer.choice, 1);
  assert.equal(first.items[2].explanation, undefined);
  const changed = await request(`/attempts/${attempt.id}/answer`, { index: 2, choice: 2 });
  assert.deepEqual(changed.items[2].answer, { choice: 2 });
  const result = await finish(attempt);
  assert.equal(result.items[2].explanation, 'Pembahasan.');
  assert.equal(result.total, result.items[2].weights[2]);

  const activity = await request('/activity?view=history');
  assert.equal(activity.practiceRecent[0].id, attempt.id);
  assert.equal(activity.stats.answers, 0);
});

test('topic countdown scales the subtest pace to the actual number of questions', async t => {
  const { request, sql } = await fixture(t, { seed: true });
  for (const [category, seconds] of [['TWK', 378], ['TIU', 384], ['TKP', 383]]) {
    sql.prepare("UPDATE questions SET topic = 'Contoh' WHERE category = ?").run(category);
    const session = await request('/attempts', { mode: 'study', category, topic: 'Contoh', count: 7 });
    assert.equal(session.size, 7);
    assert.equal(session.deadline - session.started, seconds * 1000);
  }
});

test('topic countdown survives navigation and only the last choice saved before expiry counts', async t => {
  const { request, sql, add } = await fixture(t);
  add('a', 'Soal pertama.');
  add('b', 'Soal kedua.');
  const session = await request('/attempts', { mode: 'study', topic: 'Berhitung', category: 'TIU', count: 10 });
  assert.equal(session.size, 2);
  assert.equal(session.deadline - session.started, 110_000);
  const path = '/attempts/' + session.id;
  await request(path + '/open', { index: 0 });
  await request(path + '/answer', { index: 0, choice: 0 });
  const changed = await request(path + '/answer', { index: 0, choice: 3 });
  assert.equal(changed.items[0].explanation, undefined);
  assert.equal(changed.items[0].weights, undefined);
  assert.equal((await request(path + '/open', { index: 1 })).deadline, session.deadline);
  assert.equal((await request(path)).deadline, session.deadline);
  const deadline = Date.now() - 1;
  sql.prepare('UPDATE attempts SET deadline = ? WHERE id = ?').run(deadline, session.id);
  const result = await request(path + '/answer', { index: 1, choice: 0 });
  assert.equal(result.finished, deadline);
  assert.equal(result.answered, 1);
  assert.equal(result.items[0].answer.choice, 3);
  assert.equal(result.total, result.items[0].weights[3]);
  assert.equal(result.items[1].explanation, 'Pembahasan.');
});

test('study allows jumps and pauses the per-question clock and keeps the original duration on edits', async t => {
  const { request, add, sql, start, finish } = await fixture(t);
  for (const id of ['a', 'b', 'c']) add(id, id);
  const session = await start('Berhitung');
  const path = '/attempts/' + session.id;
  assert.ok(session.items.every(q => q.prompt && q.options && !q.explanation && !q.weights));
  await request(path + '/answer', { index: 2, choice: 0 }, 409);
  // Simulate a running clock saved by an older, sequential session.
  sql.prepare('UPDATE attempts SET opened = ? WHERE id = ?').run(JSON.stringify({ 0: Date.now() - 5000 }), session.id);
  const jumped = await request(path + '/open', { index: 2 });
  assert.equal(jumped.items[0].opened, undefined);
  assert.ok(jumped.items[2].opened);
  const paused = JSON.parse(sql.prepare('SELECT opened FROM attempts').get().opened);
  assert.ok(paused[0].elapsed >= 5000);
  paused[2] -= 30000;
  sql.prepare('UPDATE attempts SET opened = ?').run(JSON.stringify(paused));
  const saved = await request(path + '/answer', { index: 2, choice: 0 });
  assert.equal(saved.items[2].explanation, undefined);
  assert.ok(saved.items[2].answer.elapsed >= 30000);
  assert.equal(saved.items[2].weights, undefined);
  const resumed = await request(path + '/open', { index: 0 });
  assert.ok(resumed.now - resumed.items[0].opened >= paused[0].elapsed);
  assert.ok(resumed.now - resumed.items[0].opened < 30000);
  const reviewed = await request(path + '/open', { index: 2 });
  assert.equal(reviewed.items[0].opened, undefined);
  const changed = await request(path + '/answer', { index: 2, choice: 1 });
  assert.equal(changed.items[2].answer.choice, 1);
  const result = await finish(session);
  assert.equal(result.answered, 1);
  assert.equal(result.totalMs, saved.items[2].answer.elapsed);
  assert.ok(result.items.every(q => q.weights && q.explanation));
});

test('explicit counts fill the set across rounds within the topic and admin limit', async t => {
  const { request, add } = await fixture(t, { limit: 3 });
  for (const id of ['a', 'b', 'c']) add(id, id);
  add('other', 'other', { topic: 'Analitis' });
  for (const mode of ['study', 'free']) {
    const config = { mode, category: 'TIU', topic: 'Berhitung' };
    for (const count of [0, 1.5, 4, '3']) await request('/attempts', { ...config, count }, 400);
    const first = await request('/attempts', { ...config, count: 2 });
    const next = await request('/attempts', { ...config, count: 2 });
    assert.equal(first.size, 2);
    assert.equal(next.size, 2);
    assert.deepEqual(new Set([...ids(first), ...ids(next)]), new Set(['a', 'b', 'c']));
    const limited = await request('/attempts', { ...config, topic: 'Analitis', count: 3 });
    assert.equal(limited.size, 1);
  }
});

test('mixed study can use subtest-sized sets with no deadline when the admin limit allows it', async t => {
  const { request } = await fixture(t, { seed: true, limit: 45 });
  for (const [category, count] of [['TWK', 30], ['TIU', 35], ['TKP', 45]]) {
    const attempt = await request('/attempts', { mode: 'study', category, count, showTotal: true });
    assert.equal(attempt.size, count);
    assert.equal(ids(attempt).size, count);
    assert.equal(attempt.deadline, null);
    assert.equal(attempt.showTotal, true);
    assert.ok(attempt.items.every(q => q.category === category && !q.weights && !q.explanation));
    await request('/attempts/' + attempt.id + '/open', { index: count - 1 });
    const updated = await request('/attempts/' + attempt.id + '/answer', { index: count - 1, choice: 0 });
    assert.equal(updated.items.at(-1).explanation, undefined);
    assert.equal(updated.items[0].explanation, undefined);
  }
});

test('explanation migration preserves custom edits and earlier snapshots', async t => {
  const { sql, request, finish } = await fixture(t, { seed: true });
  const file = new URL('../migrations/0011_pembahasan_dasar.sql', import.meta.url);
  const migration = readFileSync(file, 'utf8');
  const prompt = 'Berapa hasil 180 dikurangi 15% dari 180?';
  sql.prepare('DELETE FROM questions WHERE prompt <> ?').run(prompt);
  const old = '15% × 180 = 27. Kurangi 180 dengan 27 sehingga hasilnya 153.';
  sql.prepare('UPDATE questions SET explanation = ?').run(old);
  const start = () => request('/attempts', { mode: 'study', category: 'TIU' });
  const earlier = await start();
  sql.exec(migration);
  const current = await finish(await start());
  assert.match(current.items[0].explanation, /Persen berarti per seratus/);
  assert.equal((await finish(earlier)).items[0].explanation, old);
  sql.exec("UPDATE questions SET explanation = 'Catatan admin.'");
  sql.exec(migration);
  assert.equal(sql.prepare('SELECT explanation FROM questions').get().explanation, 'Catatan admin.');
});

test('the corrected TKP rubric gives a second payment the lowest score after choices are shuffled', async t => {
  const { sql, request } = await fixture(t, { seed: true, limit: 1 });
  sql.exec("DELETE FROM questions WHERE id <> 'tkp-076'");

  const attempt = await request('/attempts', { mode: 'study', category: 'TKP' });
  const choice = attempt.items[0].options.findIndex(option => option.startsWith('Menyarankan pembayaran kedua'));
  assert.ok(choice >= 0);
  await request(`/attempts/${attempt.id}/open`, { index: 0 });
  await request(`/attempts/${attempt.id}/answer`, { index: 0, choice });
  const result = await request(`/attempts/${attempt.id}/finish`, {});

  assert.equal(result.items[0].answer.points, 1);
  assert.match(result.items[0].explanation, /biaya ganda/);
});

test('built-in and packaged diagram questions include real PNG files', async t => {
  const { sql } = await fixture(t, { seed: true });
  const questions = sql.prepare('SELECT topic, image_path AS imagePath FROM questions').all();
  const directory = new URL('../bank-soal/', import.meta.url);
  for (const file of readdirSync(directory).filter(name => name.endsWith('.json'))) {
    questions.push(...JSON.parse(readFileSync(new URL(file, directory), 'utf8')).questions);
  }
  for (const { topic, imagePath } of questions.filter(q => needsDiagram(q.topic))) {
    assert.ok(isDiagramPath(imagePath), topic);
    const png = readFileSync(new URL('../public' + imagePath, import.meta.url));
    assert.equal(png.subarray(0, 8).toString('hex'), '89504e470d0a1a0a', imagePath);
  }
});

test('figural and matrix questions require a published PNG on creation, edit and import', async t => {
  const { request, sql } = await fixture(t, { role: 'admin' });
  const path = '/admin/questions';
  const base = {
    category: 'TIU', source: '2026', topic: 'Penalaran matriks', prompt: 'Lengkapi kisi.',
    options: ['A', 'B', 'C', 'D', 'E'], weights: [0, 0, 0, 0, 5], explanation: 'Pola isi dan kosong.',
  };
  for (const topic of ['Serial figural', 'Analogi Figural', 'Ketidaksamaan figural', 'PENALARAN  MATRIKS']) {
    assert.match((await request(path, { ...base, topic }, 400)).error, /PNG/);
  }
  const text = { ...base, topic: 'Analitis' };
  for (const imagePath of [null, '/figural/a.svg', '/figural/tidak-ada.png']) {
    const result = await request(path + '/import', { questions: [text, { ...base, imagePath }] }, 400);
    assert.match(result.error, /Soal ke-2.*PNG/);
    assert.equal(sql.prepare('SELECT COUNT(*) AS n FROM questions').get().n, 0);
  }
  const imagePath = '/figural/tiu-023.png';
  await request(path, { ...base, imagePath }, 201);
  const { id } = sql.prepare('SELECT id FROM questions').get();
  await request(path + '/' + id, base, 200, 'PATCH');
  await request(path + '/' + id, { ...base, imagePath: null }, 400, 'PATCH');
  assert.equal(sql.prepare('SELECT image_path FROM questions').get().image_path, imagePath);
});

test('import keeps distinct diagrams with the same instructions and rejects a reused diagram', async t => {
  const { request } = await fixture(t, { role: 'admin' });
  const diagram = {
    category: 'TIU', topic: 'Serial figural', source: '2026', prompt: 'Pilih panel berikutnya.',
    options: ['Panel A', 'Panel B', 'Panel C', 'Panel D', 'Panel E'], weights: [5, 0, 0, 0, 0],
    explanation: 'Panel A melanjutkan deret.',
  };
  const questions = [
    { ...diagram, imagePath: '/figural/tiu-015.png' },
    { ...diagram, imagePath: '/figural/tiu-016.png' },
    { ...diagram, imagePath: '/figural/tiu-015.png', prompt: 'Lanjutkan urutan panel.' },
  ];
  assert.deepEqual(await request('/admin/questions/import', { questions }), { added: 2, duplicates: 1 });
  const result = await request('/admin/questions', null);
  assert.deepEqual(new Set(result.questions.map(question => question.image_path)),
    new Set(['/figural/tiu-015.png', '/figural/tiu-016.png']));
});

test('importing an older pack cannot bring back a retired question', async t => {
  const { request } = await fixture(t, { role: 'admin' });
  const questions = [{
    category: 'TIU', topic: 'Berhitung', source: '2026', prompt: 'Berapa hasil 240 dikurangi 25% dari 240?',
    options: ['120', '140', '160', '180', '200'], weights: [0, 0, 0, 5, 0],
    explanation: '25% × 240 = 60, sehingga tersisa 180.',
  }];
  assert.deepEqual(await request('/admin/questions/import', { questions }), { added: 0, duplicates: 1 });
});

test('every curated package imports fully beside the built-in bank and can be retried', async t => {
  const { request, sql } = await fixture(t, { seed: true, role: 'admin' });
  const directory = new URL('../bank-soal/', import.meta.url);
  for (const file of readdirSync(directory).filter(name => name.endsWith('.json')).sort()) {
    const { questions } = JSON.parse(readFileSync(new URL(file, directory), 'utf8'));
    const path = '/admin/questions/import';
    assert.deepEqual(await request(path, { questions }), { added: questions.length, duplicates: 0 }, file);
    assert.deepEqual(await request(path, { questions }), { added: 0, duplicates: questions.length }, file);
  }

  const active = sql.prepare('SELECT * FROM questions WHERE active = 1').all();
  const normalize = text => text.normalize('NFKC').toLowerCase().match(/[\p{L}\p{N}]+/gu)?.join(' ') ?? '';
  const prompts = new Set(), keys = new Set(), combinations = new Set();
  const fresh = active.filter(q => q.id.startsWith('skd26-04-'));
  const optionTexts = new Set();
  for (const q of active) {
    const options = JSON.parse(q.options);
    const weights = JSON.parse(q.weights);
    assert.equal(new Set(options).size, 5, q.prompt);
    assert.deepEqual(weights.toSorted(), q.category === 'TKP' ? [1, 2, 3, 4, 5] : [0, 0, 0, 0, 5], q.prompt);
    const key = normalize(options[weights.indexOf(5)]);
    const combination = JSON.stringify(options.map(normalize).sort());
    assert.ok(!prompts.has(normalize(q.prompt)), q.prompt);
    assert.ok(key && !keys.has(key), key);
    assert.ok(!combinations.has(combination), q.prompt);
    prompts.add(normalize(q.prompt));
    keys.add(key);
    combinations.add(combination);
    if (!q.id.startsWith('skd26-04-')) {
      for (const option of options) optionTexts.add(option.trim().toLowerCase());
    }
  }

  for (const [category, topics] of [['TIU', 10], ['TWK', 5], ['TKP', 6]]) {
    const batch = fresh.filter(q => q.category === category);
    assert.equal(batch.length, 18);
    assert.equal(new Set(batch.map(q => q.topic)).size, topics);
  }
  for (const q of fresh) {
    assert.equal(q.source, '2026');
    assert.match(q.reference_url, /^https:\/\/(?:[\w.-]+\.go\.id|openstax\.org)\//);
    assert.ok(q.explanation.includes('\n'), q.prompt);
    // EYD options within one item may differ only in capitalization.
    const choices = JSON.parse(q.options).map(option => option.trim().toLowerCase());
    for (const text of choices) assert.ok(!optionTexts.has(text), text);
    for (const text of choices) optionTexts.add(text);
  }
  const diagrams = fresh.filter(q => q.image_path);
  assert.deepEqual(Object.fromEntries(diagrams.map(q => [q.image_path, JSON.parse(q.weights).indexOf(5)])), {
    '/figural/skd26-jejak.png': 2,
    '/figural/skd26-bingkai.png': 3,
    '/figural/skd26-batang.png': 1,
  });
});
