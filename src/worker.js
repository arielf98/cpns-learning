import { isDiagramPath, needsDiagram } from '../public/diagrams.js';
import { format, subtestMinutes, practiceDurationMs } from '../public/timing.js';

const limits = { TWK: 65, TIU: 80, TKP: 166 };
const categories = Object.keys(format);
const sessionMs = 7 * 24 * 60 * 60 * 1000;
const catMs = 100 * 60 * 1000;
const importMaxBytes = 512 * 1024;
const importMaxQuestions = 500;

class ApiError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

function json(body, status = 200, headers = {}) {
  return Response.json(body, {
    status,
    headers: { 'Cache-Control': 'no-store', 'X-Content-Type-Options': 'nosniff', ...headers },
  });
}

const prepare = (db, sql, ...values) => db.prepare(sql).bind(...values);
const one = (db, sql, ...values) => prepare(db, sql, ...values).first();
const all = async (db, sql, ...values) => (await prepare(db, sql, ...values).all()).results;
const run = (db, sql, ...values) => prepare(db, sql, ...values).run();
const studySettings = db => one(db, 'SELECT max_questions AS maxStudyQuestions FROM study_settings WHERE id = 1');

async function payload(request) {
  const input = await request.text();
  if (input.length > 18000) throw new ApiError(413, 'Isian terlalu panjang.');
  try {
    const data = JSON.parse(input);
    if (data && typeof data === 'object' && !Array.isArray(data)) return data;
  } catch {
    // Invalid JSON is handled as a validation error.
  }
  throw new ApiError(400, 'Isian tidak valid.');
}

async function digest(value) {
  const hash = await crypto.subtle.digest('SHA-256', new TextEncoder().encode(value));
  return Array.from(new Uint8Array(hash), byte => byte.toString(16).padStart(2, '0')).join('');
}

function equalHash(a, b) {
  let difference = a.length ^ b.length;
  for (let i = 0; i < a.length; i++) difference |= a.charCodeAt(i) ^ (b.charCodeAt(i) || 0);
  return difference === 0;
}

function readToken(request) {
  return (request.headers.get('Cookie') || '').match(/(?:^|;\s*)skd_session=([a-f\d-]{72})(?:;|$)/i)?.[1];
}

const demoAllowed = (env, url) => env.DEMO_MODE === '1' && ['127.0.0.1', 'localhost'].includes(url.hostname);

function sessionCookie(request, value, maxAge) {
  const secure = new URL(request.url).protocol === 'https:' ? '; Secure' : '';
  return `skd_session=${value}; Path=/; HttpOnly; SameSite=Strict; Max-Age=${maxAge}${secure}`;
}

async function currentUser(request, db) {
  const token = readToken(request);
  if (!token) return null;
  return one(db, `SELECT u.role, u.name, u.email FROM sessions s JOIN users u USING (role)
    WHERE s.token = ? AND s.expires > ?`, await digest(token), Date.now());
}

async function login(request, env, demo = false) {
  const db = env.DB;
  const input = await payload(request);
  let user;
  if (demo) {
    if (!demoAllowed(env, new URL(request.url)) || !['admin', 'user'].includes(input.role)) {
      throw new ApiError(404, 'Halaman tidak ditemukan.');
    }
    const name = input.role === 'admin' ? 'Admin' : 'Peserta';
    const email = input.role + '@demo.ruang-skd.test';
    await run(db, `INSERT OR IGNORE INTO users(role, email, name, salt, verifier) VALUES (?, ?, ?, '', '')`,
      input.role, email, name);
    user = await one(db, 'SELECT * FROM users WHERE email = ?', email);
    if (!user || user.verifier) throw new ApiError(409, 'Akun lokal sudah disiapkan. Gunakan formulir masuk.');
  } else {
    const email = typeof input.email === 'string' ? input.email.trim().toLowerCase() : '';
    const password = input.password;
    if (!email || email.length > 254 || typeof password !== 'string' || password.length > 128) {
      throw new ApiError(400, 'Isi email dan kata sandi yang valid.');
    }
    const now = Date.now();
    const client = await digest(request.headers.get('CF-Connecting-IP') || 'local');
    const expired = now - 15 * 60 * 1000;
    const count = await one(db, `INSERT INTO login_windows(client, since, hits) VALUES (?, ?, 1)
      ON CONFLICT(client) DO UPDATE SET hits = CASE WHEN since < ? THEN 1 ELSE hits + 1 END,
      since = CASE WHEN since < ? THEN excluded.since ELSE since END RETURNING hits`, client, now, expired, expired);
    if (count.hits > 15) throw new ApiError(429, 'Terlalu banyak percobaan. Coba lagi dalam 15 menit.');
    user = await one(db, 'SELECT * FROM users WHERE email = ?', email);
    const hash = await digest((user?.salt || '0'.repeat(32)) + password);
    if (!equalHash(hash, user?.verifier || '0'.repeat(64)) || !user?.verifier) {
      throw new ApiError(401, 'Email atau kata sandi salah.');
    }
  }
  const token = crypto.randomUUID() + crypto.randomUUID();
  const now = Date.now();
  await db.batch([
    prepare(db, 'DELETE FROM sessions WHERE expires <= ?', now),
    prepare(db, 'DELETE FROM login_windows WHERE since < ?', now - 86400000),
    prepare(db, 'INSERT INTO sessions(token, role, expires) VALUES (?, ?, ?)', await digest(token), user.role, now + sessionMs),
    prepare(db, 'UPDATE users SET last_login = ?, login_count = login_count + 1 WHERE role = ?', now, user.role),
  ]);
  return json({ user: { role: user.role, name: user.name, email: user.email } }, 200,
    { 'Set-Cookie': sessionCookie(request, token, sessionMs / 1000) });
}

function shuffled(items) {
  const result = [...items];
  for (let i = result.length - 1; i > 0; i--) {
    const j = Math.floor(Math.random() * (i + 1));
    [result[i], result[j]] = [result[j], result[i]];
  }
  return result;
}

function parsedQuestion(row) {
  return { ...row, options: JSON.parse(row.options), weights: JSON.parse(row.weights) };
}

function questionKey({ category, prompt, image_path }) {
  if (image_path) return `${category}:image:${image_path}`;
  const text = prompt.normalize('NFKC').toLowerCase().replace(/\s+/gu, ' ').trim().replace(/[.!?]+$/u, '').trim();
  return `${category}:text:${text}`;
}

function uniqueQuestions(rows) {
  const unique = new Map();
  for (const row of rows) {
    const key = questionKey(row);
    if (!unique.has(key)) unique.set(key, row);
  }
  return [...unique.values()];
}

function snapshot(row) {
  const { id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path } = parsedQuestion(row);
  const indices = [0, 1, 2, 3, 4];
  const order = image_path ? indices : shuffled(indices);
  return {
    id, category, topic, source, prompt, explanation, referenceUrl: reference_url, imagePath: image_path,
    options: order.map(index => options[index]), weights: order.map(index => weights[index]),
  };
}

function mix(rows, size) {
  const quotas = [['2026', 0.50], ['2024', 0.30], ['Tryout', 0.15]];
  const picked = quotas.flatMap(([source, share]) =>
    rows.filter(row => row.source === source).slice(0, Math.floor(size * share)));
  const used = new Set(picked.map(row => row.id));
  return shuffled(picked.concat(rows.filter(row => !used.has(row.id)).slice(0, size - picked.length)));
}

function chooseCat(rows, pack, rotating) {
  const ids = new Set(pack ? JSON.parse(pack.ids) : []);
  const pool = uniqueQuestions(shuffled(rows).sort((a, b) =>
    (Number(ids.has(b.id)) - Number(ids.has(a.id))) * (rotating ? -1 : 1)));
  return categories.flatMap(category => {
    const available = pool.filter(row => row.category === category);
    if (available.length < format[category]) {
      throw new ApiError(409, `Perlu ${format[category]} soal aktif ${category}. Saat ini tersedia ${available.length}.`);
    }
    if (!rotating && ids.size) {
      const reserved = available.filter(row => ids.has(row.id));
      if (reserved.length === format[category]
          && (reserved.some(row => row.source === 'Tryout') || !available.some(row => row.source === 'Tryout'))) {
        return shuffled(reserved);
      }
    }
    return mix(available, format[category]);
  });
}

function attemptSummary(row) {
  const questions = JSON.parse(row.questions);
  const answers = JSON.parse(row.answers);
  const scores = { TWK: 0, TIU: 0, TKP: 0 };
  let totalMs = 0;
  for (const [index, answer] of Object.entries(answers)) {
    scores[questions[index].category] += answer.points;
    totalMs += answer.elapsed ?? 0;
  }
  return {
    id: row.id, mode: row.mode, category: row.category, topic: row.topic, showTotal: Boolean(row.show_total),
    started: row.started, finished: row.finished, deadline: row.deadline,
    answered: Object.keys(answers).length, size: questions.length,
    scores, total: Object.values(scores).reduce((sum, score) => sum + score, 0), totalMs,
    meetsThreshold: categories.every(category => scores[category] >= limits[category]),
  };
}

async function expire(db, role) {
  await run(db, `UPDATE attempts SET finished = deadline
    WHERE role = ? AND finished IS NULL AND deadline <= ?`, role, Date.now());
}

async function getAttempt(db, user, id) {
  await expire(db, user.role);
  const row = await one(db, 'SELECT * FROM attempts WHERE id = ? AND role = ?', id, user.role);
  if (!row) throw new ApiError(404, 'Sesi tidak ditemukan.');
  return row;
}

function publicAttempt(row) {
  const summary = attemptSummary(row);
  const questions = JSON.parse(row.questions);
  const answers = JSON.parse(row.answers);
  const opened = JSON.parse(row.opened);
  const immediateFeedback = row.mode === 'study' || row.mode === 'free';
  const items = questions.map((question, index) => {
    const { id, category, topic, source, prompt, options, weights, explanation } = question;
    const item = { id, category, topic, source, prompt, options, imagePath: question.imagePath,
      opened: typeof opened[index] === 'number' ? opened[index] : undefined };
    if (row.finished || (immediateFeedback && answers[index])) {
      return { ...item, weights, explanation, referenceUrl: question.referenceUrl, answer: answers[index] };
    }
    if (answers[index]) item.answer = { choice: answers[index].choice };
    return item;
  });
  if (!immediateFeedback && !row.finished) {
    const { scores, total, meetsThreshold, ...progress } = summary;
    return { ...progress, items, now: Date.now() };
  }
  return { ...summary, items, now: Date.now() };
}

async function studyTopics(db) {
  const rows = await all(db, 'SELECT category, topic, prompt, image_path FROM questions WHERE active = 1 ORDER BY topic');
  const topics = new Map();
  const categoryCounts = new Map();
  for (const row of rows) {
    const { category, topic } = row;
    const group = `${category}:${topic}`;
    if (!topics.has(group)) topics.set(group, { category, topic, keys: new Set() });
    if (!categoryCounts.has(category)) categoryCounts.set(category, new Set());
    const key = questionKey(row);
    topics.get(group).keys.add(key);
    categoryCounts.get(category).add(key);
  }
  return [...topics.values()].map(({ category, topic, keys }) =>
    ({ category, topic, count: keys.size, categoryCount: categoryCounts.get(category).size }));
}

async function startPractice(db, user, input) {
  const { category, mode } = input;
  if (!categories.includes(category)) throw new ApiError(400, 'Pilih materi latihan.');
  const subtest = mode === 'subtest';
  const topic = !subtest && typeof input.topic === 'string' && input.topic ? input.topic : null;
  const activeSubtest = "SELECT * FROM attempts WHERE role = ? AND mode = 'subtest' AND category = ? AND finished IS NULL";
  if (subtest) {
    await expire(db, user.role);
    const active = await one(db, activeSubtest, user.role, category);
    if (active) return publicAttempt(active);
  }
  const [rows, settings] = await Promise.all([
    all(db, 'SELECT * FROM questions WHERE active = 1 AND category = ? AND (? IS NULL OR topic = ?)', category, topic, topic),
    subtest ? null : studySettings(db),
  ]);
  const pool = uniqueQuestions(shuffled(rows));
  if (subtest && pool.length < format[category]) {
    throw new ApiError(409, `Perlu ${format[category]} soal aktif ${category}. Saat ini tersedia ${pool.length}.`);
  }
  if (!pool.length) throw new ApiError(409, 'Belum ada soal aktif untuk materi ini.');

  const requested = subtest ? format[category] : input.count ?? settings.maxStudyQuestions;
  if (!subtest && (!Number.isSafeInteger(requested) || requested < 1 || requested > settings.maxStudyQuestions)) {
    throw new ApiError(400, `Pilih antara 1 dan ${settings.maxStudyQuestions} soal.`);
  }
  const size = Math.min(requested, pool.length);
  const historyFilter = 'role = ? AND mode = ? AND category = ?';
  for (let attempt = 0; attempt < 3; attempt++) {
    const history = await all(db, `SELECT j.value ->> '$.prompt' AS prompt,
      j.value ->> '$.imagePath' AS image_path, COUNT(*) AS appearances, MAX(a.rowid) AS last_used
      FROM attempts a, json_each(a.questions) j WHERE ${historyFilter}
      GROUP BY prompt, image_path`, user.role, mode, category);
    const usage = new Map();
    let latest = 0;
    for (const item of history) {
      const key = questionKey({ category, ...item });
      const previous = usage.get(key);
      usage.set(key, {
        appearances: (previous?.appearances ?? 0) + item.appearances,
        lastUsed: Math.max(previous?.lastUsed ?? 0, item.last_used),
      });
      latest = Math.max(latest, item.last_used);
    }
    const ranked = pool.map(row => ({ ...usage.get(questionKey(row)), row }));
    const fewest = ranked.reduce((min, item) => Math.min(min, item.appearances ?? 0), Infinity);
    const round = ranked.filter(item => (item.appearances ?? 0) === fewest);
    const selected = fewest === 0
      ? mix(round.map(item => item.row), Math.min(size, round.length))
      : shuffled(round.sort((a, b) => a.lastUsed - b.lastUsed).slice(0, size).map(item => item.row));
    if ((subtest || input.count != null) && selected.length < size) {
      const remaining = ranked.filter(item => item.appearances > fewest)
        .sort((a, b) => a.appearances - b.appearances || a.lastUsed - b.lastUsed);
      selected.push(...remaining.slice(0, size - selected.length).map(item => item.row));
    }
    const id = crypto.randomUUID();
    const now = Date.now();
    const deadline = subtest || (mode === 'study' && topic)
      ? now + practiceDurationMs(category, selected.length) : null;
    // If another request created a session in this category, reselect with its questions in history.
    const result = await run(db, `INSERT INTO attempts(id, role, mode, category, topic, show_total, questions, started, deadline)
      SELECT ?, ?, ?, ?, ?, ?, ?, ?, ?
      WHERE COALESCE((SELECT MAX(rowid) FROM attempts WHERE ${historyFilter}), 0) = ?
      ON CONFLICT DO NOTHING`,
    id, user.role, mode, category, topic, Number(mode === 'study' && input.showTotal === true),
    JSON.stringify((subtest ? shuffled(selected) : selected).map(snapshot)), now, deadline,
    user.role, mode, category, latest);
    if (result.meta.changes) return publicAttempt(await getAttempt(db, user, id));
    if (subtest) {
      const active = await one(db, activeSubtest, user.role, category);
      if (active) return publicAttempt(active);
    }
  }
  throw new ApiError(409, 'Latihan baru saja dimulai. Coba lagi.');
}

async function startAttempt(db, user, input) {
  if (['study', 'subtest', 'free'].includes(input.mode)) return startPractice(db, user, input);
  if (input.mode !== 'cat') throw new ApiError(400, 'Pilih mode latihan.');
  await expire(db, user.role);
  const activeCat = "SELECT * FROM attempts WHERE role = ? AND mode = 'cat' AND finished IS NULL";
  const active = await one(db, activeCat, user.role);
  if (active) return publicAttempt(active);
  const rows = await all(db, 'SELECT * FROM questions WHERE active = 1');
  if (!rows.length) throw new ApiError(409, 'Belum ada soal aktif untuk materi ini.');
  const selected = chooseCat(rows, await one(db, 'SELECT * FROM cat_pack WHERE id = 1'), false);
  const now = Date.now();
  await run(db, `INSERT INTO attempts(id, role, mode, questions, started, deadline)
    VALUES (?, ?, 'cat', ?, ?, ?)
    ON CONFLICT(role) WHERE mode = 'cat' AND finished IS NULL DO NOTHING`,
  crypto.randomUUID(), user.role, JSON.stringify(selected.map(snapshot)), now, now + catMs);
  const row = await one(db, activeCat, user.role);
  if (!row) throw new ApiError(409, 'Sesi sudah diselesaikan. Silakan mulai lagi.');
  return publicAttempt(row);
}

async function changeAttempt(db, user, id, action, input) {
  const row = await getAttempt(db, user, id);
  if (row.finished) return publicAttempt(row);
  const now = Date.now();
  if (action === 'finish') {
    await run(db, 'UPDATE attempts SET finished = COALESCE(MIN(deadline, ?), ?) WHERE id = ? AND finished IS NULL', now, now, id);
    return publicAttempt(await getAttempt(db, user, id));
  }
  const index = input.index;
  const questions = JSON.parse(row.questions);
  const answers = JSON.parse(row.answers);
  const study = row.mode === 'study';
  const immediateFeedback = study || row.mode === 'free';
  if (!Number.isInteger(index) || !questions[index]) throw new ApiError(400, 'Nomor soal tidak valid.');
  const path = '$."' + index + '"';
  if (action === 'open' && study) {
    // A number is a running start time (also used by older sessions).
    // Pause the previous clock, even when jumping to a checked question.
    const clocks = JSON.parse(row.opened);
    for (const [key, start] of Object.entries(clocks)) {
      if (typeof start === 'number' && !answers[key]) clocks[key] = { elapsed: Math.max(0, now - start) };
    }
    if (!answers[index]) clocks[index] = now - (clocks[index]?.elapsed ?? 0);
    const result = await run(db, 'UPDATE attempts SET opened = ? WHERE id = ? AND opened = ? AND finished IS NULL',
      JSON.stringify(clocks), id, row.opened);
    if (!result.meta.changes) throw new ApiError(409, 'Sesi berubah. Muat ulang untuk melanjutkan.');
  }
  if (action === 'answer') {
    if (immediateFeedback && answers[index]) return publicAttempt(row);
    const choice = input.choice;
    if (!Number.isInteger(choice) || choice < 0 || choice > 4) throw new ApiError(400, 'Pilih satu jawaban.');
    const opened = JSON.parse(row.opened)[index];
    if (study && typeof opened !== 'number') throw new ApiError(409, 'Buka soal sebelum menjawab.');
    const answer = { choice, points: questions[index].weights[choice], elapsed: study ? Math.max(0, now - opened) : null };
    await run(db, `UPDATE attempts SET answers = CASE WHEN mode IN ('study', 'free')
      THEN json_insert(answers, ?, json(?)) ELSE json_set(answers, ?, json(?)) END
      WHERE id = ? AND finished IS NULL AND (deadline IS NULL OR deadline > ?)`,
      path, JSON.stringify(answer), path, JSON.stringify(answer), id, now);
  }
  return publicAttempt(await getAttempt(db, user, id));
}

async function activity(db, forHistory = false) {
  await expire(db, 'user');
  const history = forHistory
    ? Promise.all(['cat', 'study'].map(mode => all(db,
      `SELECT * FROM attempts WHERE role = ? AND mode = ? AND finished IS NOT NULL
        ORDER BY finished DESC, id DESC LIMIT 30`, 'user', mode))).then(groups => groups.flat())
    : all(db, "SELECT * FROM attempts WHERE role = ? AND mode IN ('cat', 'study') AND finished IS NOT NULL ORDER BY finished DESC LIMIT 30", 'user');
  const [recent, active, stats, practiceActive, practiceRecent] = await Promise.all([
    history,
    all(db, "SELECT * FROM attempts WHERE role = ? AND mode IN ('cat', 'study') AND finished IS NULL ORDER BY started DESC LIMIT 30", 'user'),
    one(db, `SELECT COALESCE(SUM(CASE WHEN mode = 'cat' AND finished IS NOT NULL THEN 1 ELSE 0 END), 0) AS cats,
      COALESCE(SUM(CASE WHEN mode = 'study' AND finished IS NOT NULL THEN 1 ELSE 0 END), 0) AS studies,
      COALESCE(SUM(CASE WHEN mode = 'study' THEN (SELECT COUNT(*) FROM json_each(answers)) ELSE 0 END), 0) AS answers,
      (SELECT COALESCE(AVG(json_extract(j.value, '$.elapsed')), 0)
        FROM attempts a, json_each(a.answers) j WHERE a.role = 'user' AND a.mode = 'study') AS average
      FROM attempts WHERE role = 'user'`),
    all(db, "SELECT * FROM attempts WHERE role = ? AND mode IN ('subtest', 'free') AND finished IS NULL ORDER BY started DESC LIMIT 30", 'user'),
    forHistory ? all(db, `SELECT * FROM attempts WHERE role = ? AND mode IN ('subtest', 'free') AND finished IS NOT NULL
      ORDER BY finished DESC, id DESC LIMIT 30`, 'user') : [],
  ]);
  return { recent: recent.map(attemptSummary), active: active.map(attemptSummary), stats,
    practiceActive: practiceActive.map(attemptSummary), practiceRecent: practiceRecent.map(attemptSummary) };
}

function validateQuestion(input) {
  const trim = (value, max) => typeof value === 'string' && value.trim().length <= max ? value.trim() : '';
  const { category, source } = input;
  const topic = trim(input.topic, 80);
  const prompt = trim(input.prompt, 2200);
  const explanation = trim(input.explanation, 2200);
  const options = Array.isArray(input.options) ? input.options.map(item => trim(item, 850)) : [];
  const weights = Array.isArray(input.weights) ? input.weights : [];
  if (!categories.includes(category) || !['2024', '2026', 'Tryout', 'Mandiri'].includes(source) || !topic || !prompt
      || !explanation || options.length !== 5 || options.some(option => !option)
      || new Set(options.map(option => option.toLowerCase())).size !== 5) {
    throw new ApiError(400, 'Isi topik, soal, lima pilihan berbeda, dan pembahasan.');
  }
  const expected = category === 'TKP' ? '1,2,3,4,5' : '0,0,0,0,5';
  if (weights.some(weight => !Number.isInteger(weight)) || [...weights].sort((a, b) => a - b).join(',') !== expected) {
    throw new ApiError(400, category === 'TKP' ? 'Isi bobot TKP 1–5, masing-masing tepat sekali.' : 'Pilih satu kunci jawaban.');
  }
  let referenceUrl = null;
  if (input.referenceUrl) {
    const reference = trim(input.referenceUrl, 512);
    const url = URL.parse(reference);
    if (url?.protocol !== 'https:' || url.username || url.password) {
      throw new ApiError(400, 'Tautan rujukan harus menggunakan HTTPS.');
    }
    referenceUrl = url.href;
  }
  const imagePath = input.imagePath || null;
  if (!imagePath && needsDiagram(topic)) {
    throw new ApiError(400, 'Soal figural dan Penalaran Matriks wajib memakai diagram PNG. Isi imagePath dari /figural/.');
  }
  if (imagePath !== null && !isDiagramPath(imagePath)) {
    throw new ApiError(400, 'Gunakan path gambar PNG dari folder /figural/.');
  }
  return [category, topic, source, prompt, JSON.stringify(options), JSON.stringify(weights), explanation, referenceUrl, imagePath];
}

async function checkDiagram(assets, origin, path, prefix = '') {
  if (!path) return;
  const response = await assets.fetch(new Request(new URL(path, origin), { method: 'HEAD' }));
  if (!response.ok || response.headers.get('Content-Type') !== 'image/png') {
    throw new ApiError(400, prefix + 'Diagram PNG belum tersedia di ' + path);
  }
}

async function importQuestions(db, request, assets) {
  const tooLarge = () => new ApiError(413, 'Ukuran file maksimal 512 KB.');
  if (Number(request.headers.get('Content-Length')) > importMaxBytes) throw tooLarge();
  const file = await request.arrayBuffer();
  if (file.byteLength > importMaxBytes) throw tooLarge();

  let questions;
  try {
    const data = JSON.parse(new TextDecoder('utf-8', { fatal: true }).decode(file));
    questions = data?.questions;
  } catch {
    throw new ApiError(400, 'File JSON tidak valid. Gunakan format seperti di contoh.');
  }
  if (!Array.isArray(questions) || questions.length < 1 || questions.length > importMaxQuestions) {
    throw new ApiError(400, `Isi daftar “questions” dengan 1–${importMaxQuestions} soal.`);
  }

  const created = Date.now();
  const diagrams = new Map();
  const statements = questions.map((question, index) => {
    try {
      if (!question || typeof question !== 'object' || Array.isArray(question)) {
        throw new ApiError(400, 'Gunakan objek soal seperti di file contoh.');
      }
      const values = validateQuestion(question);
      const [category, , , prompt, , , , , imagePath] = values;
      if (imagePath && !diagrams.has(imagePath)) diagrams.set(imagePath, index + 1);
      return prepare(db, `INSERT INTO questions(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path, created)
        SELECT ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?
        WHERE NOT EXISTS (SELECT 1 FROM questions WHERE category = ?
          AND (image_path = ? OR (? IS NULL AND image_path IS NULL AND prompt = ? COLLATE NOCASE)))
        AND NOT EXISTS (SELECT 1 FROM retired_questions WHERE category = ? AND is_image = ? AND content = ?)`,
      crypto.randomUUID(), ...values, created, category, imagePath, imagePath, prompt,
      category, Number(imagePath !== null), imagePath ?? prompt);
    } catch (error) {
      if (!(error instanceof ApiError)) throw error;
      throw new ApiError(error.status, `Soal ke-${index + 1}. ${error.message}`);
    }
  });
  const images = [...diagrams];
  for (let i = 0; i < images.length; i += 6) {
    await Promise.all(images.slice(i, i + 6).map(([path, number]) =>
      checkDiagram(assets, request.url, path, `Soal ke-${number}. `)));
  }
  const results = await db.batch(statements);
  const added = results.reduce((count, result) => count + result.meta.changes, 0);
  return json({ added, duplicates: questions.length - added }, added ? 201 : 200);
}

async function adminRoute(db, path, method, request, assets) {
  if (path === '/api/admin/stats' && method === 'GET') {
    return json({ ...await activity(db), learner: await one(db,
      "SELECT name, email, login_count, last_login FROM users WHERE role = 'user'") });
  }
  if (path === '/api/admin/questions' && method === 'GET') {
    const [questions, pack, settings] = await Promise.all([
      all(db, 'SELECT * FROM questions ORDER BY created DESC, id'),
      one(db, 'SELECT revision, rotated FROM cat_pack WHERE id = 1'),
      studySettings(db),
    ]);
    return json({ questions: questions.map(parsedQuestion), pack, ...settings });
  }
  if (path === '/api/admin/study-settings' && method === 'PATCH') {
    const { maxStudyQuestions } = await payload(request);
    if (!Number.isSafeInteger(maxStudyQuestions) || maxStudyQuestions < 1) {
      throw new ApiError(400, 'Isi jumlah maksimum soal dengan bilangan bulat positif.');
    }
    await run(db, 'UPDATE study_settings SET max_questions = ? WHERE id = 1', maxStudyQuestions);
    return json({ maxStudyQuestions });
  }
  if (path === '/api/admin/questions' && method === 'POST') {
    const values = validateQuestion(await payload(request));
    await checkDiagram(assets, request.url, values.at(-1));
    await run(db, `INSERT INTO questions(id, category, topic, source, prompt, options, weights, explanation, reference_url, image_path, created)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)`, crypto.randomUUID(), ...values, Date.now());
    return json({ ok: true }, 201);
  }
  if (path === '/api/admin/questions/import' && method === 'POST') return importQuestions(db, request, assets);
  const item = path.match(/^\/api\/admin\/questions\/([\w-]+)$/);
  if (item && method === 'PATCH') {
    const input = await payload(request);
    const toggleActive = typeof input.active === 'boolean';
    if (!toggleActive && !Object.hasOwn(input, 'imagePath')) {
      const current = await one(db, 'SELECT image_path FROM questions WHERE id = ?', item[1]);
      if (!current) throw new ApiError(404, 'Soal tidak ditemukan.');
      input.imagePath = current.image_path;
    }
    const values = toggleActive ? null : validateQuestion(input);
    if (values) await checkDiagram(assets, request.url, values.at(-1));
    const result = toggleActive
      ? await run(db, 'UPDATE questions SET active = ? WHERE id = ?', Number(input.active), item[1])
      : await run(db, `UPDATE questions SET category = ?, topic = ?, source = ?, prompt = ?, options = ?, weights = ?,
        explanation = ?, reference_url = ?, image_path = ? WHERE id = ?`, ...values, item[1]);
    if (!result.meta.changes) throw new ApiError(404, 'Soal tidak ditemukan.');
    return json({ ok: true });
  }
  if (path === '/api/admin/rotate' && method === 'POST') {
    const previous = await one(db, 'SELECT * FROM cat_pack WHERE id = 1');
    const rows = await all(db, 'SELECT * FROM questions WHERE active = 1');
    const ids = chooseCat(rows, previous, true).map(row => row.id);
    const pack = await one(db, `INSERT INTO cat_pack(id, ids, rotated) VALUES (1, ?, ?)
      ON CONFLICT(id) DO UPDATE SET ids = excluded.ids, rotated = excluded.rotated, revision = revision + 1
      WHERE revision = ? RETURNING revision, rotated`, JSON.stringify(ids), Date.now(), previous?.revision ?? 0);
    if (!pack) throw new ApiError(409, 'Paket baru saja diperbarui. Muat ulang lalu coba lagi.');
    return json({ pack });
  }
  throw new ApiError(404, 'Halaman tidak ditemukan.');
}

async function api(request, env, url) {
  const { DB: db } = env;
  const path = url.pathname;
  const method = request.method;
  if (method !== 'GET' && request.headers.get('Origin') !== url.origin) {
    throw new ApiError(403, 'Permintaan ditolak.');
  }
  if (path === '/api/login' && method === 'POST') return login(request, env);
  if (path === '/api/demo' && method === 'POST') return login(request, env, true);
  if (path === '/api/logout' && method === 'POST') {
    const token = readToken(request);
    if (token) await run(db, 'DELETE FROM sessions WHERE token = ?', await digest(token));
    return json({ ok: true }, 200, { 'Set-Cookie': sessionCookie(request, '', 0) });
  }
  const user = await currentUser(request, db);
  if (path === '/api/session' && method === 'GET') return json({ user, demo: demoAllowed(env, url) });
  if (!user) throw new ApiError(401, 'Silakan masuk kembali untuk melanjutkan.');
  if (path.startsWith('/api/admin/')) {
    if (user.role !== 'admin') throw new ApiError(403, 'Halaman ini khusus admin.');
    return adminRoute(db, path, method, request, env.ASSETS);
  }
  if (user.role !== 'user') throw new ApiError(403, 'Gunakan akun peserta untuk mengerjakan latihan.');
  if (path === '/api/activity' && method === 'GET') {
    const [progress, settings] = await Promise.all([activity(db, url.searchParams.get('view') === 'history'), studySettings(db)]);
    return json({ ...progress, ...settings, subtestMinutes });
  }
  if (path === '/api/topics' && method === 'GET') return json(await studyTopics(db));
  if (path === '/api/attempts' && method === 'POST') return json(await startAttempt(db, user, await payload(request)), 201);
  const attempt = path.match(/^\/api\/attempts\/([a-f\d-]{36})(?:\/(open|answer|finish))?$/);
  if (attempt) {
    if (method === 'GET' && !attempt[2]) return json(publicAttempt(await getAttempt(db, user, attempt[1])));
    if (method === 'POST' && attempt[2]) return json(await changeAttempt(db, user, attempt[1], attempt[2], await payload(request)));
  }
  throw new ApiError(404, 'Halaman tidak ditemukan.');
}

export default {
  async fetch(request, env) {
    const url = new URL(request.url);
    if (!url.pathname.startsWith('/api/')) {
      const response = await env.ASSETS.fetch(request);
      const headers = new Headers(response.headers);
      headers.set('Content-Security-Policy', "default-src 'self'; script-src 'self'; style-src 'self'; img-src 'self' data:; object-src 'none'; base-uri 'none'; frame-ancestors 'none'; form-action 'self'");
      headers.set('X-Content-Type-Options', 'nosniff');
      headers.set('Referrer-Policy', 'strict-origin-when-cross-origin');
      return new Response(response.body, { status: response.status, headers });
    }
    try {
      return await api(request, env, url);
    } catch (error) {
      if (error instanceof ApiError) return json({ error: error.message }, error.status);
      console.error(error.message);
      return json({ error: 'Terjadi gangguan. Coba lagi sebentar.' }, 500);
    }
  },
};
