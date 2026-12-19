import assert from 'node:assert/strict';
import { readFileSync, readdirSync } from 'node:fs';
import { DatabaseSync } from 'node:sqlite';
import { test } from 'node:test';
import worker from '../src/worker.js';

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
  const env = { DB, DEMO_MODE: '1' };
  const login = await worker.fetch(new Request(`${origin}/api/demo`, {
    method: 'POST', headers: { Origin: origin }, body: JSON.stringify({ role }),
  }), env);
  assert.equal(login.status, 200);
  const headers = { Origin: origin, Cookie: login.headers.get('Set-Cookie').split(';')[0] };

  async function request(path, input) {
    const response = await worker.fetch(new Request(`${origin}/api${path}`, {
      headers, ...(input && { method: 'POST', body: JSON.stringify(input) }),
    }), env);
    assert.ok(response.ok, `${response.status} ${await response.clone().text()}`);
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

test('the corrected TKP rubric gives a second payment the lowest score after choices are shuffled', async t => {
  const { sql, request } = await fixture(t, { seed: true, limit: 1 });
  sql.exec("DELETE FROM questions WHERE id <> 'tkp-076'");

  const attempt = await request('/attempts', { mode: 'study', category: 'TKP' });
  const choice = attempt.items[0].options.findIndex(option => option.startsWith('Menyarankan pembayaran kedua'));
  assert.ok(choice >= 0);
  await request(`/attempts/${attempt.id}/open`, { index: 0 });
  const result = await request(`/attempts/${attempt.id}/answer`, { index: 0, choice });

  assert.equal(result.items[0].answer.points, 1);
  assert.match(result.items[0].explanation, /biaya ganda/);
});

test('import keeps distinct diagrams with the same instructions and rejects a reused diagram', async t => {
  const { request } = await fixture(t, { role: 'admin' });
  const diagram = {
    category: 'TIU', topic: 'Serial figural', source: '2026', prompt: 'Pilih panel berikutnya.',
    options: ['Panel A', 'Panel B', 'Panel C', 'Panel D', 'Panel E'], weights: [5, 0, 0, 0, 0],
    explanation: 'Panel A melanjutkan deret.',
  };
  const questions = [
    { ...diagram, imagePath: '/figural/one.png' },
    { ...diagram, imagePath: '/figural/two.png' },
    { ...diagram, imagePath: '/figural/one.png', prompt: 'Lanjutkan urutan panel.' },
  ];
  assert.deepEqual(await request('/admin/questions/import', { questions }), { added: 2, duplicates: 1 });
  const result = await request('/admin/questions', null);
  assert.deepEqual(new Set(result.questions.map(question => question.image_path)),
    new Set(['/figural/one.png', '/figural/two.png']));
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
  const { request } = await fixture(t, { seed: true, role: 'admin' });
  const directory = new URL('../bank-soal/', import.meta.url);
  for (const file of readdirSync(directory).filter(name => name.endsWith('.json')).sort()) {
    const { questions } = JSON.parse(readFileSync(new URL(file, directory), 'utf8'));
    const path = '/admin/questions/import';
    assert.deepEqual(await request(path, { questions }), { added: questions.length, duplicates: 0 }, file);
    assert.deepEqual(await request(path, { questions }), { added: 0, duplicates: questions.length }, file);
  }
});
