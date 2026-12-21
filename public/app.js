import { icon, info, sourceNames } from './content.js';
import { isDiagramPath, needsDiagram } from './diagrams.js';
import { practiceDurationMs } from './timing.js';

const app = document.querySelector('#app');
const notice = document.querySelector('#notice');
const dialog = document.querySelector('#dialog');
const letters = 'ABCDE';
const sections = Object.keys(info);
const emptyActivity = () => ({ stats: { cats: 0, studies: 0, answers: 0, average: 0 }, recent: [], active: [], practiceActive: [], practiceRecent: [] });
const state = {
  user: null, demo: false, loading: true, page: '', activity: emptyActivity(), topics: [],
  attempt: null, index: 0, reviewIndex: -1, choice: null, drafts: {}, flags: [], palette: false, skew: 0,
  catCategory: '', questions: [], pack: null, learner: null,
  filter: { query: '', category: '', source: '', active: '' }, bankPage: 1,
};
let routeVersion = 0;
let noticeTimer;
let busy = false;
let expiryRequested = false;
const esc = value => String(value ?? '').replace(/[&<>"']/g, char => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[char]));
const showDate = value => value ? new Intl.DateTimeFormat('id-ID', {
  day: 'numeric', month: 'short', year: 'numeric', hour: '2-digit', minute: '2-digit', timeZone: 'Asia/Jakarta',
}).format(value) : '—';
const duration = ms => {
  const seconds = Math.round(ms / 1000);
  const minutes = Math.floor(seconds / 60);
  return minutes ? `${minutes} m ${seconds % 60} dtk` : `${seconds} dtk`;
};

class RequestError extends Error {
  constructor(status, message) {
    super(message);
    this.status = status;
  }
}

async function api(path, body, method = 'POST') {
  const options = body === undefined ? {} : {
    method, headers: { 'Content-Type': 'application/json' }, body: body instanceof File ? body : JSON.stringify(body),
  };
  let response;
  try {
    response = await fetch('/api' + path, options);
  } catch {
    throw new RequestError(0, 'Koneksi terputus. Coba lagi saat tersambung.');
  }
  const data = await response.json();
  if (!response.ok) throw new RequestError(response.status, data.error || 'Permintaan gagal.');
  return data;
}

function flash(message, error = false) {
  notice.textContent = message;
  notice.className = 'notice' + (error ? ' error' : '');
  notice.hidden = false;
  clearTimeout(noticeTimer);
  noticeTimer = setTimeout(() => { notice.hidden = true; }, 5200);
}

function showError(error) {
  if (error.status === 401 && state.user) {
    state.user = null;
    state.loading = false;
    closeDialog();
    render();
  }
  if (dialog.open) {
    const previous = dialog.querySelector('.dialog-error');
    const message = previous || document.createElement('p');
    message.className = 'dialog-error';
    message.setAttribute('role', 'alert');
    message.textContent = error.message;
    if (!previous) dialog.querySelector('.dialog-wrap').append(message);
    message.scrollIntoView({ block: 'nearest' });
    return;
  }
  flash(error.message, true);
}

const readLocal = (key, fallback) => {
  try { return JSON.parse(localStorage.getItem(key)) ?? fallback; } catch { return fallback; }
};
const storeLocal = (key, value) => {
  try { localStorage.setItem(key, JSON.stringify(value)); } catch { /* Private browsing can disable storage. */ }
};
const route = (href, label, options = {}) => `<a class="btn ${options.variant || 'primary'}" href="#${href}">${options.leading ? icon(options.leading, 18) : ''}${label}${options.trailing ? icon(options.trailing, 18) : ''}</a>`;
const button = (action, label, options = {}) => `<button type="button" class="btn ${options.variant || 'primary'}" data-action="${action}" ${options.value === undefined ? '' : `data-value="${esc(options.value)}"`} ${options.disabled ? 'disabled' : ''}>${options.leading ? icon(options.leading, 18) : ''}${label}${options.trailing ? icon(options.trailing, 18) : ''}</button>`;
const sectionChip = category => `<span class="chip ${info[category].color}">${category}</span>`;
const sourceLabel = (source, url) => url?.startsWith('https://')
  ? `<a class="source-link" href="${esc(url)}" target="_blank" rel="noopener noreferrer">${sourceNames[source]}</a>`
  : sourceNames[source];
const questionImage = path => path ? `<img class="question-image" src="${esc(path)}" alt="Diagram soal dan lima gambar pilihan A sampai E" decoding="async" loading="lazy">` : '';
const logo = `<span class="brand-mark">${icon('logo', 22)}</span><span>Ruang<span class="brand-accent">SKD</span><small>LATIHAN CPNS</small></span>`;
const shortName = name => (name || 'Peserta').trim().split(/\s+/)[0];
const avatar = name => esc((name || 'P').trim().split(/\s+/).slice(0, 2).map(piece => piece[0]).join('').toUpperCase());

function loginPage() {
  return `<main class="login-layout" id="main">
    <section class="login-visual">
      <span class="brand">${logo}</span>
      <div class="login-story">
        <span class="hero-kicker"><span class="flag-mini"></span> CPNS KEMENLU 2026</span>
        <h1>Persiapan SKD<br>dimulai di sini.</h1>
        <p>Pelajari materi, latih kecepatan, dan ukur kesiapanmu lewat simulasi CAT.</p>
      </div>
    </section>
    <section class="login-main">
      <div class="login-card">
        <div class="brand mobile-brand">${logo}</div>
        <span class="icon-tile violet">${icon('shield', 22)}</span>
        <h2>Masuk ke Ruang SKD</h2>
        <p>Gunakan akun yang sudah disiapkan untukmu.</p>
        <form id="login-form">
          <label>Email<input name="email" type="email" autocomplete="username" placeholder="nama@email.com" required maxlength="254"></label>
          <label>Kata sandi<span class="password-field"><input name="password" type="password" autocomplete="current-password" placeholder="Masukkan kata sandi" required maxlength="128"><button type="button" class="plain password-toggle" data-action="password" aria-label="Tampilkan kata sandi">${icon('eye', 19)}</button></span></label>
          <button class="btn primary login-submit" type="submit">Masuk ${icon('arrow', 18)}</button>
        </form>
        ${state.demo ? `<div class="demo-entry"><p>Pratinjau lokal</p><div>${button('demo', 'Masuk sebagai peserta', { value: 'user', variant: 'secondary' })}${button('demo', 'Masuk sebagai admin', { value: 'admin', variant: 'secondary' })}</div></div>` : ''}
      </div>
    </section>
  </main>`;
}

const userNav = [
  ['home', 'Beranda', 'home'], ['belajar', 'Belajar', 'book'], ['simulasi', 'Simulasi CAT', 'screen'], ['riwayat', 'Riwayat', 'history'],
];
const adminNav = [['admin', 'Statistik peserta', 'stats'], ['bank', 'Bank soal', 'book']];
const hasImmediateFeedback = session => session.mode === 'study' || session.mode === 'free';
const sessionLabel = session => session.mode === 'cat' ? 'Simulasi CAT'
  : `${{ subtest: 'Latihan Subtes', free: 'Latihan Bebas' }[session.mode] ?? 'Latihan'} ${session.category}`;

function activeNav(key) {
  if (state.page === key) return true;
  if (state.page.startsWith('materi/')) return key === 'belajar';
  if (state.page.startsWith('sesi/')) return key === (state.attempt?.mode === 'cat' ? 'simulasi' : 'belajar');
  return false;
}

function shell(contents) {
  const admin = state.user.role === 'admin';
  const nav = admin ? adminNav : userNav;
  const navMarkup = nav.map(([key, label, glyph]) => `<a href="#${key}" class="nav-link ${activeNav(key) ? 'active' : ''}" ${activeNav(key) ? 'aria-current="page"' : ''}>${icon(glyph, 20)}<span>${label}</span></a>`).join('');
  const current = nav.find(([key]) => activeNav(key));
  return `<div class="shell">
    <aside class="sidebar">
      <a class="brand" href="#${admin ? 'admin' : 'home'}" aria-label="Beranda Ruang SKD">${logo}</a>
      <nav class="side-nav" aria-label="Menu utama">${navMarkup}</nav>
      <div class="sidebar-footer">
        <div class="profile"><span class="avatar">${avatar(state.user.name)}</span><div><strong>${esc(state.user.name)}</strong><small>${admin ? 'Administrator' : 'Peserta'}</small></div></div>
        <button class="plain signout" type="button" data-action="logout" aria-label="Keluar" title="Keluar">${icon('logout', 20)}</button>
      </div>
    </aside>
    <header class="topbar">
      <a class="brand top-brand" href="#${admin ? 'admin' : 'home'}" aria-label="Beranda Ruang SKD">${logo}</a>
      <span class="breadcrumb">${icon(current?.[2] || 'home', 17)} ${current?.[1] || 'Ruang SKD'}</span>
      <div class="top-actions"><span class="top-tag"><span class="flag-mini"></span> Kemenlu 2026</span><button class="plain top-logout" type="button" data-action="logout" aria-label="Keluar" title="Keluar">${icon('logout', 20)}</button></div>
    </header>
    <main class="main" id="main" tabindex="-1">${contents}</main>
    <nav class="bottom-nav" aria-label="Menu utama seluler">${navMarkup}</nav>
  </div>`;
}

function heading(title, description, before = '') {
  return `<div class="page-heading">${before}<h1>${title}</h1>${description ? `<p>${description}</p>` : ''}</div>`;
}

function studyQuestionCount(category, topic) {
  const topics = state.topics.filter(item => item.category === category);
  if (topic) return topics.find(item => item.topic === topic)?.count ?? 0;
  return topics[0]?.categoryCount ?? topics.reduce((sum, item) => sum + item.count, 0);
}

function topicCards() {
  return `<div class="topic-grid">${sections.map(category => {
    const item = info[category];
    const count = studyQuestionCount(category);
    return `<a class="topic-card ${item.color}" href="#materi/${category}">
      <div class="topic-top"><span class="icon-tile ${item.color}">${icon(item.icon, 23)}</span><span class="topic-count">${count} soal</span></div>
      <strong>${category}</strong><h3>${item.name}</h3>
      <p>${item.description}</p><span class="topic-link">Pelajari materi ${icon('arrow', 17)}</span>
    </a>`;
  }).join('')}</div>`;
}

function metric(glyph, label, value, color) {
  return `<div class="metric"><span class="icon-tile ${color}">${icon(glyph, 21)}</span><div><strong>${value}</strong><span>${label}</span></div></div>`;
}

function dashboard() {
  const { stats, active } = state.activity;
  const cat = active.find(attempt => attempt.mode === 'cat');
  return `${heading(`Selamat datang, ${esc(shortName(state.user.name))}!`, 'Pilih materi yang ingin kamu latih atau ukur kemampuanmu dengan simulasi penuh.')}
    <section class="hero">
      <div class="hero-content">
        <span class="hero-kicker"><span class="hero-dot"></span> SIMULASI CAT</span>
        <h2>Siap hadapi<br>SKD Kemenlu.</h2>
        <div class="hero-meta"><span>${icon('list', 17)} 110 soal</span><span>${icon('clock', 17)} 100 menit</span><span>Formasi umum</span></div>
        ${route(cat ? 'sesi/' + cat.id : 'simulasi', cat ? 'Lanjutkan simulasi' : 'Mulai simulasi', { variant: 'light', trailing: 'arrow' })}
      </div>
    </section>
    <section class="section-block">
      <div class="section-heading"><div><h2>Belajar per materi</h2><p>Kerjakan soal dan lihat pembahasan setiap jawaban.</p></div>${route('belajar', 'Semua materi', { variant: 'text', trailing: 'arrow' })}</div>
      ${topicCards()}
    </section>
    <section class="section-block">
      <div class="section-heading"><div><h2>Progres latihan</h2><p>Lihat aktivitas belajarmu dari waktu ke waktu.</p></div>${route('riwayat', 'Lihat riwayat', { variant: 'text', trailing: 'arrow' })}</div>
      <div class="metrics">${metric('check', 'Jawaban latihan', stats.answers, 'violet')}${metric('screen', 'Simulasi selesai', stats.cats, 'rose')}${metric('clock', 'Rata-rata per soal', stats.answers ? duration(stats.average) : '—', 'teal')}</div>
    </section>`;
}

function studyPage() {
  const ongoing = state.activity.active.filter(item => item.mode === 'study');
  return `${heading('Belajar per materi', 'Pilih jumlah soal, lompat antarsoal, dan baca pembahasan setelah memeriksa jawaban.')}
    ${topicCards()}
    ${ongoing.length ? `<section class="section-block"><div class="section-heading"><div><h2>Lanjutkan latihan</h2></div></div>${historyList(ongoing)}</section>` : ''}
    ${practiceModes()}`;
}

function practiceModes() {
  const { practiceActive, subtestMinutes } = state.activity;
  const ongoingFree = practiceActive.filter(item => item.mode === 'free');
  return `<section class="section-block" aria-labelledby="practice-modes-title">
    <div class="section-heading"><h2 id="practice-modes-title">Mode latihan</h2></div>
    <div class="practice-modes">
      <article class="panel practice-mode">
        <span class="icon-tile violet">${icon('clock', 20)}</span>
        <h3>Latihan Subtes</h3><p>Kerjakan satu subtes dengan batas waktu. Pembahasan tersedia setelah selesai.</p>
        <ul class="practice-options">${sections.map(category => {
          const { count } = info[category];
          const available = studyQuestionCount(category);
          const active = practiceActive.find(item => item.mode === 'subtest' && item.category === category);
          return `<li><span>${sectionChip(category)} <small>${count} soal · ${subtestMinutes[category]} menit</small>
            ${!active && available < count ? `<small class="muted">Tersedia ${available} soal</small>` : ''}</span>
            ${active ? route('sesi/' + active.id, `Lanjutkan ${category}`, { variant: 'secondary' })
              : button('subtest-setup', `Mulai ${category}`, { value: category, variant: 'secondary', disabled: available < count })}</li>`;
        }).join('')}</ul>
      </article>
      <article class="panel practice-mode">
        <span class="icon-tile teal">${icon('list', 20)}</span>
        <h3>Latihan Bebas</h3><p>Pilih nomor soal dalam urutan apa saja dan periksa jawaban tanpa batas waktu.</p>
        <ul class="practice-options">${sections.map(category => `<li>${sectionChip(category)}
          ${button('free-setup', `Latihan Bebas ${category}`, { value: category, variant: 'secondary', disabled: !studyQuestionCount(category) })}</li>`).join('')}</ul>
      </article>
    </div>
    ${ongoingFree.length ? `<div class="practice-resume"><div class="section-heading"><h3>Lanjutkan Latihan Bebas</h3></div>${historyList(ongoingFree)}</div>` : ''}
  </section>`;
}

function material(category) {
  const item = info[category];
  if (!item) return heading('Materi tidak ditemukan', '', route('belajar', 'Kembali ke materi', { variant: 'text', leading: 'back' }));
  const topics = state.topics.filter(topic => topic.category === category);
  const active = state.activity.active.find(session => session.mode === 'study' && session.category === category);
  return `${heading(item.name, item.description, route('belajar', 'Semua materi', { variant: 'text back-link', leading: 'back' }))}
    <div class="material-grid">
      <section class="panel material-main">
        <div class="section-heading"><div><h2>Pilih topik</h2><p>Pilih hingga ${Math.min(studyQuestionCount(category), state.activity.maxStudyQuestions)} soal per sesi. Batas waktu mengikuti jumlah soal yang kamu pilih.</p></div>${sectionChip(category)}</div>
        <div class="topics-list">${topics.length ? topics.map(({ topic, count }) => `<details class="topic-detail">
          <summary><span>${esc(topic)}</span><small>${count} soal</small>${icon('down', 17)}</summary>
          <div><p>${esc(item.topics[topic] || 'Kerjakan latihan dan pelajari pembahasan untuk topik ini.')}</p>
          ${button('study-setup', 'Latih topik ini', { value: JSON.stringify({ category, topic }), variant: 'secondary', trailing: 'arrow' })}</div>
        </details>`).join('') : '<p class="muted">Belum ada topik aktif.</p>'}</div>
      </section>
      <aside class="panel material-side">
        <span class="icon-tile ${item.color}">${icon(item.icon, 23)}</span>
        <h2>Latihan campuran ${category}</h2>
        <p>Kerjakan soal dari berbagai topik. Durasi per soal dicatat otomatis dan total waktu dapat ditampilkan sesuai pilihanmu.</p>
        ${button('study-setup', 'Mulai latihan', { value: JSON.stringify({ category }), trailing: 'arrow', disabled: !topics.length })}
        ${active ? route('sesi/' + active.id, 'Lanjutkan sesi sebelumnya', { variant: 'text', trailing: 'chevron' }) : ''}
      </aside>
    </div>`;
}

function catPage() {
  const active = state.activity.active.find(item => item.mode === 'cat');
  return `${heading('Simulasi CAT', 'Latihan penuh SKD CPNS Kemenlu untuk formasi umum.')}
    <section class="hero prep-hero"><div class="hero-content">
      <span class="hero-kicker"><span class="hero-dot"></span> FORMAT SKD 2026</span>
      <h2>110 soal.<br>100 menit.</h2>
      ${active ? route('sesi/' + active.id, 'Lanjutkan simulasi', { variant: 'light', trailing: 'arrow' })
        : button('cat-setup', 'Mulai simulasi', { variant: 'light', trailing: 'arrow' })}
    </div></section>
    <section class="section-block"><div class="section-heading"><div><h2>Komposisi dan ambang batas</h2><p>Ambang batas formasi umum berlaku untuk masing-masing bagian.</p></div></div>
      <div class="topic-grid">${sections.map(category => {
        const item = info[category];
        return `<article class="topic-card ${item.color}"><div class="topic-top"><span class="icon-tile ${item.color}">${icon(item.icon, 23)}</span><span class="topic-count">${item.count} soal</span></div>
          <strong>${category}</strong><h3>${item.name}</h3><p>Ambang batas ${item.threshold} dari ${item.count * 5} poin.</p></article>`;
      }).join('')}</div></section>
    <section class="panel guide"><h2>Selama simulasi</h2><ul><li>Waktu terus berjalan ketika halaman ditutup.</li><li>Kamu dapat melompat, menandai soal, dan mengubah jawaban selama waktu masih tersedia.</li><li>Hasil dan pembahasan ditampilkan setelah sesi berakhir.</li></ul>
      <a href="https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf" target="_blank" rel="noopener noreferrer">Rujukan Kepmen PANRB 674/2026 ${icon('arrow', 15)}</a>
    </section>`;
}

const categoryQuery = category => category ? '?kategori=' + category : '';

function historyList(items, { links = true, catCategory = '' } = {}) {
  if (!items.length) return `<div class="panel empty"><span class="icon-tile violet">${icon('history', 24)}</span><h3>Belum ada sesi di sini</h3><p>Sesi yang sudah dikerjakan akan muncul di bagian ini.</p></div>`;
  return `<div class="history-list panel">${items.map(item => {
    const label = `${sessionLabel(item)}${item.topic ? ' · ' + esc(item.topic) : ''}`;
    let status = `${item.answered}/${item.size} soal`;
    if (item.finished && item.mode === 'cat') {
      status = catCategory ? `${item.scores[catCategory]}/${info[catCategory].count * 5} poin` : `${item.total}/550 poin`;
    }
    const inner = `<span class="icon-tile ${item.mode === 'cat' ? 'violet' : 'teal'}">${icon(item.mode === 'cat' ? 'screen' : 'book', 20)}</span><span class="history-label"><strong>${label}</strong><small>${showDate(item.finished || item.started)} WIB</small></span><span class="history-status">${status}</span>${links ? icon('chevron', 17) : ''}`;
    return links ? `<a class="history-row" href="#sesi/${item.id}${categoryQuery(catCategory)}">${inner}</a>` : `<div class="history-row">${inner}</div>`;
  }).join('')}</div>`;
}

function catHistoryList() {
  return historyList(state.activity.recent.filter(item => item.mode === 'cat'), { catCategory: state.catCategory });
}

function historyPage() {
  const study = state.activity.recent.filter(item => item.mode === 'study');
  const { practiceActive, practiceRecent } = state.activity;
  return `${heading('Riwayat latihan', 'Buka kembali sesi dan pembahasanmu.')}
    ${state.activity.active.length ? `<section class="section-block first"><div class="section-heading"><h2>Dalam pengerjaan</h2></div>${historyList(state.activity.active)}</section>` : ''}
    <section class="section-block first" aria-labelledby="cat-history-title">
      <div class="section-heading"><h2 id="cat-history-title">Riwayat simulasi CAT</h2></div>
      <div class="history-filters" role="group" aria-label="Kategori skor simulasi">
        ${['', ...sections].map(category => `<button type="button" class="btn secondary history-filter"
          data-action="cat-history-filter" data-value="${category}" aria-controls="cat-history-list"
          aria-pressed="${state.catCategory === category}">${category || 'Semua kategori'}</button>`).join('')}
      </div>
      <div id="cat-history-list">${catHistoryList()}</div>
    </section>
    ${study.length ? `<section class="section-block first"><div class="section-heading"><h2>Riwayat belajar</h2></div>${historyList(study)}</section>` : ''}
    ${practiceActive.length ? `<section class="section-block first"><div class="section-heading"><h2>Subtes dan latihan bebas dalam pengerjaan</h2></div>${historyList(practiceActive)}</section>` : ''}
    ${practiceRecent.length ? `<section class="section-block first"><div class="section-heading"><h2>Riwayat subtes dan latihan bebas</h2></div>${historyList(practiceRecent)}</section>` : ''}`;
}

function questionPalette(attempt) {
  const pending = i => !attempt.items[i].answer && state.drafts[i] != null;
  return `<aside class="panel palette ${state.palette ? 'expanded' : ''}" id="palette">
    <button class="plain palette-heading" data-action="toggle-palette" type="button" aria-expanded="${state.palette}"><span>${icon('list', 19)} Navigasi soal</span><span>${attempt.answered}/${attempt.size} ${icon('down', 17)}</span></button>
    <div class="palette-body">
      <div class="palette-legend"><span><i class="legend answered"></i>Dijawab</span><span><i class="legend marked"></i>Ditandai</span>
        ${hasImmediateFeedback(attempt) ? '<span><i class="legend pending"></i>Belum diperiksa</span>' : ''}</div>
      <div class="number-grid">${attempt.items.map((item, i) =>
        `<button type="button" class="number ${item.answer ? 'answered' : pending(i) ? 'pending' : ''} ${state.flags.includes(i) ? 'marked' : ''} ${i === state.index ? 'current' : ''}" data-action="jump" data-value="${i}" aria-label="Soal ${i + 1}${item.answer ? ', dijawab' : pending(i) ? ', belum diperiksa' : ''}${state.flags.includes(i) ? ', ditandai' : ''}" ${i === state.index ? 'aria-current="step"' : ''}>${i + 1}</button>`).join('')}</div>
    </div>
  </aside>`;
}

function progress(value, limit, label) {
  return `<progress class="progress" value="${value}" max="${limit}" aria-label="${label}"></progress>`;
}

function optionsFor(item, choice, reveal, locked = false) {
  return `<div class="options">${item.options.map((option, index) => {
    const selected = index === choice;
    const best = reveal && item.weights[index] === 5;
    const wrong = reveal && selected && !best;
    const inner = `<span class="choice-letter">${letters[index]}</span><span class="choice-text">${esc(option)}</span>
      ${reveal && item.category === 'TKP' ? `<span class="weight">${item.weights[index]} poin</span>` : ''}
      ${best ? `<span class="choice-check" aria-label="Jawaban terbaik">${icon('check', 19)}</span>` : ''}`;
    const classes = `option ${selected ? 'selected' : ''} ${best ? 'best' : ''} ${wrong ? 'suboptimal' : ''}`;
    return locked ? `<div class="${classes}" ${selected ? 'aria-label="Jawabanmu"' : ''}>${inner}</div>`
      : `<button type="button" class="${classes}" data-action="choice" data-value="${index}" aria-pressed="${selected}">${inner}</button>`;
  }).join('')}</div>`;
}

function attemptPage() {
  const session = state.attempt;
  const review = session.items[state.reviewIndex];
  if (review?.weights) return explanationPage(session, review, state.reviewIndex);
  if (session.finished) return resultsPage(session);
  const immediateFeedback = hasImmediateFeedback(session);
  const study = session.mode === 'study';
  const item = session.items[state.index];
  const answered = Boolean(item.answer);
  const reveal = immediateFeedback && answered;
  const marked = state.flags.includes(state.index);
  const isLast = state.index === session.size - 1;
  const previous = button('jump', 'Sebelumnya', { value: state.index - 1, variant: 'secondary', leading: 'back', disabled: state.index === 0 });
  const next = button('jump', 'Selanjutnya', { value: state.index + 1, trailing: 'arrow', disabled: isLast });
  const checkAnswer = button('study-answer', 'Periksa jawaban', { trailing: 'check', disabled: state.choice === null });
  const firstBlank = session.items.findIndex(q => !q.answer);
  const forward = !isLast ? next : immediateFeedback && firstBlank >= 0 && firstBlank !== state.index
    ? button('jump', 'Ke soal kosong', { value: firstBlank, trailing: 'arrow' })
    : button('finish-setup', 'Selesai', { trailing: 'check' });
  return `<div class="session-header">
    <div class="session-head-text">${route('riwayat', 'Simpan dan kembali', { variant: 'text back-link', leading: 'back' })}<h1>${sessionLabel(session)}</h1>
    <span>Soal ${state.index + 1} dari ${session.size} · ${session.answered} dijawab</span></div>
    ${session.deadline != null ? countdown()
      : study ? `<div class="timer relaxed" title="Durasi soal">${icon('clock', 20)} <span id="study-clock">${answered ? duration(item.answer.elapsed) : '0 dtk'}</span></div>` : ''}
  </div>
  ${progress(session.answered, session.size, 'Jumlah soal dijawab')}
  <div class="session-grid">
    <section class="panel question-panel">
      <div class="question-meta">
        ${!immediateFeedback ? '' : `${sectionChip(item.category)} <span>${esc(item.topic)}</span>`}
        <button type="button" class="plain mark-button ${marked ? 'is-marked' : ''}" data-action="mark" aria-pressed="${marked}" aria-label="${marked ? 'Soal ditandai' : 'Tandai soal'}">${icon('bookmark', 18)} <span>${marked ? 'Ditandai' : 'Tandai'}</span></button>
      </div>
      <h2 class="question-prompt" id="question-title" tabindex="-1">${esc(item.prompt)}</h2>
      ${questionImage(item.imagePath)}
      ${optionsFor(item, !immediateFeedback || reveal ? item.answer?.choice : state.choice, reveal, reveal)}
      ${reveal ? feedback(session, item, state.index) : ''}
      <div class="question-actions">
        ${immediateFeedback && !reveal ? checkAnswer : ''}
        ${previous}${forward}
      </div>
      ${study && session.showTotal ? `<p class="study-total">${icon('clock', 16)} Total durasi jawaban · ${duration(session.totalMs)}</p>` : ''}
    </section>
    <div class="session-aside">${questionPalette(session)}
      ${button('finish-setup', session.mode === 'cat' ? 'Akhiri simulasi' : 'Akhiri sesi', { variant: 'secondary wide', leading: 'check' })}</div>
  </div>`;
}

function sessionLink(session, param, index) {
  const query = new URLSearchParams({ [param]: index + 1 });
  if (state.catCategory) query.set('kategori', state.catCategory);
  return 'sesi/' + session.id + '?' + query;
}

function feedback(session, item, index) {
  const best = item.weights.indexOf(5);
  const { choice, points, elapsed } = item.answer ?? {};
  const intro = item.explanation.split('\n', 1)[0];
  const label = item.category === 'TKP' ? 'Respons terbaik' : 'Jawaban benar';
  return `<div class="explanation ${points === 5 ? 'correct' : ''}" tabindex="-1">
    <div><strong>${label} ${letters[best]}</strong><span>${item.answer ? 'Pilihanmu ' + letters[choice] + ' · ' + points + '/5 poin' : 'Tidak dijawab'}${elapsed != null ? ' · ' + duration(elapsed) : ''}</span></div>
    ${intro.length <= 190 ? `<p>${esc(intro)}</p>` : ''}
    ${route(sessionLink(session, 'bahas', index), 'Baca pembahasan lengkap', { variant: 'secondary', trailing: 'arrow' })}
  </div>`;
}

function explanationPage(session, item, index) {
  const back = route(sessionLink(session, 'nomor', index), session.finished ? 'Kembali ke hasil' : 'Kembali ke soal', { variant: 'text back-link', leading: 'back' });
  const best = item.weights.indexOf(5);
  const tkp = item.category === 'TKP';
  const choice = item.answer?.choice;
  const topics = info[item.category].topics;
  const principle = Object.hasOwn(topics, item.topic) ? topics[item.topic] : '';
  const compare = tkp && (choice == null || choice === best) ? item.weights.indexOf(4) : choice;
  const option = i => `<strong>${letters[i]} · ${item.weights[i]}/5 poin</strong><p>${esc(item.options[i])}</p>`;
  return `<article class="lesson">
    ${!session.finished && session.deadline != null ? countdown() : ''}
    ${heading('Pembahasan soal ' + (index + 1), item.category + ' · ' + esc(item.topic), back)}
    <div class="panel">
      <h2 class="question-prompt">${esc(item.prompt)}</h2>${questionImage(item.imagePath)}
      <div class="lesson-answer">
        <h3>${tkp ? 'Respons terbaik' : 'Jawaban benar'}${choice === best ? ' · Pilihanmu' : ''}</h3>${option(best)}
      </div>
      ${choice == null ? '<p class="muted">Kamu melewati soal ini.</p>' : ''}
      ${principle ? `<section><h3>Konsep dasar</h3><p>${esc(principle)}</p></section>` : ''}
      <section><h3>${tkp ? 'Mengapa respons ini mendapat 5 poin?' : 'Cara menemukan jawaban'}</h3>
        ${item.explanation.split(/\n+/).map(line => `<p>${esc(line)}</p>`).join('')}
      </section>
      ${compare != null && compare !== best ? `<section class="lesson-compare">
        <h3>${compare === choice ? 'Bandingkan dengan pilihanmu' : 'Bandingkan dengan respons 4 poin'}</h3>${option(compare)}
      </section>` : ''}
      <details class="lesson-options"><summary>Lihat semua pilihan</summary>${optionsFor(item, choice, true, true)}</details>
      <small>${sourceLabel(item.source, item.referenceUrl)}</small>
    </div>
    ${back}
  </article>`;
}

function resultsPage(session) {
  const isCat = session.mode === 'cat';
  const categoryFilter = isCat ? state.catCategory : '';
  const scoreCategories = categoryFilter ? [categoryFilter] : sections;
  const title = { cat: 'Hasil simulasi', subtest: 'Hasil subtes ' + session.category, free: 'Hasil latihan bebas' }[session.mode] ?? 'Hasil latihan';
  return `${heading(title, showDate(session.finished) + ' WIB', route('riwayat' + categoryQuery(categoryFilter), 'Kembali ke riwayat', { variant: 'text back-link', leading: 'back' }))}
    <section class="panel result-hero">
      <span class="icon-tile violet">${icon(isCat ? 'trophy' : 'target', 27)}</span>
      <div><span>${isCat ? 'Skor simulasi' : 'Poin latihan ' + session.category}</span><strong>${session.total}<small> / ${session.size * 5}</small></strong></div>
      <div class="result-state">${isCat ? `<span class="chip ${session.meetsThreshold ? 'teal' : 'rose'}">${session.meetsThreshold ? 'Memenuhi' : 'Belum memenuhi'} ambang batas</span>` : ''}
        ${session.mode === 'study' && session.finished === session.deadline ? '<span class="chip rose">Waktu habis</span>' : ''}
        <p>${session.answered}/${session.size} soal dijawab${session.deadline != null ? ' · ' + duration(session.finished - session.started) : ''}</p>
        ${!isCat && session.showTotal ? `<p>Total durasi jawaban · ${duration(session.totalMs)}</p>` : ''}</div>
    </section>
    ${isCat ? `<div class="metrics score-metrics">${scoreCategories.map(category => {
      const item = info[category];
      return metric(item.icon, `${category} · Ambang ${item.threshold}`, `${session.scores[category]} / ${item.count * 5}`, item.color);
    }).join('')}</div>` : ''}
    <section class="section-block"><div class="section-heading"><div><h2>Pembahasan soal${categoryFilter ? ' ' + categoryFilter : ''}</h2><p>Buka tiap soal untuk melihat jawaban dan alasan penilaiannya.</p></div>
      ${categoryFilter ? route('sesi/' + session.id, 'Semua soal', { variant: 'text', trailing: 'arrow' }) : ''}</div>
      <div class="topics-list panel review-list">${session.items.map((item, index) => (!categoryFilter || categoryFilter === item.category) ? `<details class="topic-detail" id="review-${index}">
        <summary><span>${index + 1}. ${item.category} · ${esc(item.topic)}</span><small>${item.answer ? item.answer.points + '/5 poin' : 'Kosong'}</small>${icon('down', 17)}</summary>
        <div><p class="review-prompt">${esc(item.prompt)}</p>${questionImage(item.imagePath)}${optionsFor(item, item.answer?.choice, true, true)}
        ${feedback(session, item, index)}</div>
      </details>` : '').join('')}</div>
    </section>`;
}

function adminStats() {
  const { learner, activity } = state;
  const { stats, recent, active } = activity;
  return `${heading('Statistik peserta', 'Pantau aktivitas belajar dan hasil simulasi peserta.')}
    <section class="panel learner-panel"><span class="avatar large">${avatar(learner?.name)}</span>
      <div><h2>${esc(learner?.name || 'Akun peserta belum disiapkan')}</h2><p>${esc(learner?.email || 'Riwayat akan muncul setelah peserta mulai belajar.')}</p></div>
      ${learner ? `<div class="learner-meta"><span>Login terakhir</span><strong>${showDate(learner.last_login)}${learner.last_login ? ' WIB' : ''}</strong><span>${learner.login_count} kali masuk</span></div>` : ''}
    </section>
    <div class="metrics admin-metrics">${metric('book', 'Sesi belajar selesai', stats.studies, 'teal')}
    ${metric('screen', 'Simulasi selesai', stats.cats, 'violet')}${metric('check', 'Jawaban latihan', stats.answers, 'rose')}
    ${metric('clock', 'Rata-rata per soal', stats.answers ? duration(stats.average) : '—', 'violet')}</div>
    ${active.length ? `<section class="section-block"><div class="section-heading"><h2>Dalam pengerjaan</h2></div>${historyList(active, { links: false })}</section>` : ''}
    <section class="section-block"><div class="section-heading"><h2>Riwayat terbaru</h2></div>${historyList(recent, { links: false })}</section>`;
}

function bankRows() {
  const { query, category, source, active } = state.filter;
  const found = state.questions.filter(item => (!category || item.category === category)
    && (!source || item.source === source)
    && (!active || String(item.active) === active)
    && `${item.prompt} ${item.topic} ${sourceNames[item.source]}`.toLowerCase().includes(query.trim().toLowerCase()));
  const size = 12;
  const pages = Math.max(1, Math.ceil(found.length / size));
  state.bankPage = Math.min(state.bankPage, pages);
  const from = (state.bankPage - 1) * size;
  return `${found.length ? found.slice(from, from + size).map(item => `<article class="bank-row">
    <div class="bank-detail"><div>${sectionChip(item.category)} <span>${esc(item.topic)} · ${sourceLabel(item.source, item.reference_url)}</span></div><h3>${esc(item.prompt)}</h3></div>
    <span class="chip ${item.active ? 'teal' : 'neutral'}">${item.active ? 'Aktif' : 'Arsip'}</span>
    <div class="bank-actions">${button('edit-question', 'Edit', { variant: 'secondary compact', leading: 'edit', value: item.id })}
    ${button('active-setup', item.active ? 'Arsipkan' : 'Aktifkan', { variant: 'text compact', value: item.id })}</div>
  </article>`).join('') : '<div class="empty"><h3>Tidak ada soal yang cocok</h3><p>Ubah pencarian atau filter untuk melihat soal lainnya.</p></div>'}
  <div class="pagination"><span>${found.length ? from + 1 : 0}–${Math.min(from + size, found.length)} dari ${found.length} soal</span>
    <div>${button('bank-page', 'Sebelumnya', { variant: 'secondary compact', value: state.bankPage - 1, disabled: state.bankPage <= 1 })}
    ${button('bank-page', 'Berikutnya', { variant: 'secondary compact', value: state.bankPage + 1, disabled: state.bankPage >= pages })}</div></div>`;
}

function adminBank() {
  const { filter } = state;
  const activeCount = state.questions.filter(item => item.active).length;
  return `<div class="bank-heading">${heading('Bank soal', 'Kelola soal latihan dan paket simulasi CAT.')}
    <div class="bank-heading-actions">
      ${button('import-questions', 'Impor soal', { variant: 'secondary' })}
      ${button('add-question', 'Tambah soal', { leading: 'plus' })}
    </div></div>
    <section class="panel bank-control"><span class="icon-tile teal">${icon('list', 23)}</span>
      <div><h2>Batas soal latihan</h2><p>Maksimum ${state.maxStudyQuestions} soal per sesi latihan.</p></div>
      ${button('study-settings', 'Ubah batas', { variant: 'secondary', leading: 'edit' })}</section>
    <section class="panel bank-control"><span class="icon-tile violet">${icon('rotate', 23)}</span>
      <div><h2>${state.pack ? 'Paket CAT #' + state.pack.revision : 'Rotasi paket CAT'}</h2>
        <p>${state.pack ? 'Terakhir dirotasi ' + showDate(state.pack.rotated) + ' WIB.' : 'Paket dipilih dari soal aktif. Rotasi menetapkan paket untuk simulasi berikutnya.'}</p>
        <div class="pack-counts">${sections.map(category => `<span>${category} ${state.questions.filter(item => item.active && item.category === category).length}/${info[category].count} minimum</span>`).join('')}</div></div>
      ${button('rotate-setup', 'Rotasi soal', { variant: 'secondary', leading: 'rotate' })}</section>
    <section class="section-block bank-section"><div class="section-heading"><div><h2>Daftar soal</h2><p>${activeCount} soal aktif dari ${state.questions.length} soal.</p></div></div>
    <div class="panel">
      <div class="bank-filters">
        <label class="search-box">${icon('search', 19)}<span class="sr-only">Cari soal</span><input id="bank-query" type="search" value="${esc(filter.query)}" placeholder="Cari soal atau topik"></label>
        <label><span class="sr-only">Kategori</span><select id="bank-category"><option value="">Semua kategori</option>${sections.map(category => `<option ${category === filter.category ? 'selected' : ''}>${category}</option>`).join('')}</select></label>
        <label><span class="sr-only">Jenis rujukan</span><select id="bank-source"><option value="">Semua rujukan</option>${Object.entries(sourceNames).map(([key, name]) => `<option value="${key}" ${key === filter.source ? 'selected' : ''}>${name}</option>`).join('')}</select></label>
        <label><span class="sr-only">Status</span><select id="bank-active"><option value="">Semua status</option><option value="1" ${filter.active === '1' ? 'selected' : ''}>Aktif</option><option value="0" ${filter.active === '0' ? 'selected' : ''}>Arsip</option></select></label>
      </div>
      <div id="bank-rows">${bankRows()}</div>
    </div></section>`;
}

function render() {
  if (!state.user) {
    if (state.loading) app.innerHTML = '<main class="initial" id="main" aria-busy="true">Memuat Ruang SKD…</main>';
    else app.innerHTML = loginPage();
    return;
  }
  let contents;
  if (state.loading) contents = '<div class="panel empty" aria-busy="true">Memuat halaman…</div>';
  else if (state.loadError) contents = `<div class="panel empty"><h2>Halaman belum termuat</h2><p>${esc(state.loadError)}</p>${button('retry', 'Coba lagi')}</div>`;
  else if (state.page === 'admin') contents = adminStats();
  else if (state.page === 'bank') contents = adminBank();
  else if (state.page === 'belajar') contents = studyPage();
  else if (state.page === 'simulasi') contents = catPage();
  else if (state.page === 'riwayat') contents = historyPage();
  else if (state.page.startsWith('materi/')) contents = material(state.page.split('/')[1]);
  else if (state.page.startsWith('sesi/')) contents = attemptPage();
  else contents = dashboard();
  app.innerHTML = shell(contents);
  paintClocks();
}

function go(page) {
  if (location.hash.slice(1) === page) return loadRoute();
  location.hash = page;
}

function setAttempt(attempt, options = {}) {
  if (state.attempt !== attempt) state.skew = attempt.now - Date.now();
  state.attempt = attempt;
  state.index = options.index ?? resumeIndex(attempt);
  const flags = readLocal('cat-flags-' + attempt.id, []);
  state.flags = Array.isArray(flags) ? flags : [];
  if (attempt.finished || !hasImmediateFeedback(attempt)) state.drafts = {};
  if (attempt.finished && hasImmediateFeedback(attempt)) storeLocal('drafts-' + attempt.id, null);
  const draft = state.drafts[state.index];
  state.choice = !attempt.items[state.index].answer && Number.isInteger(draft) && draft >= 0 && draft < 5 ? draft : null;
  expiryRequested = false;
}

function saveDraft(attempt, index, choice) {
  if (choice == null) delete state.drafts[index];
  else state.drafts[index] = choice;
  storeLocal('drafts-' + attempt.id, state.drafts);
}

function resumeIndex(attempt) {
  const cursor = readLocal('cat-index-' + attempt.id, null);
  if (Number.isInteger(cursor) && attempt.items[cursor]) return cursor;
  return Math.max(0, attempt.items.findIndex(item => !item.answer));
}

async function openStudy(attempt, index) {
  if (attempt.mode !== 'study' || attempt.finished) return attempt;
  const current = attempt.items.findIndex(item => !item.answer && item.opened != null);
  if (current === index || (current < 0 && attempt.items[index].answer)) return attempt;
  return api(`/attempts/${attempt.id}/open`, { index });
}

async function loadRoute() {
  if (!state.user) return;
  const version = ++routeVersion;
  const admin = state.user.role === 'admin';
  const [requested, query] = location.hash.slice(1).split('?');
  const params = new URLSearchParams(query);
  const category = params.get('kategori');
  const number = Number(params.get('nomor')) - 1;
  state.reviewIndex = Number(params.get('bahas')) - 1;
  const valid = admin ? adminNav.some(([page]) => page === requested)
    : userNav.some(([page]) => page === requested) || /^materi\/(TWK|TIU|TKP)$/.test(requested) || /^sesi\/[\da-f-]{36}$/.test(requested);
  state.page = valid ? requested : admin ? 'admin' : 'home';
  state.catCategory = sections.includes(category) ? category : '';
  state.attempt = null;
  state.palette = false;
  state.loadError = '';
  state.loading = true;
  render();
  window.scrollTo(0, 0);
  try {
    if (state.page === 'admin') {
      const { learner, ...activity } = await api('/admin/stats');
      if (version !== routeVersion) return;
      Object.assign(state, { learner, activity });
    } else if (state.page === 'bank') {
      const data = await api('/admin/questions');
      if (version !== routeVersion) return;
      Object.assign(state, data);
    } else if (state.page.startsWith('sesi/')) {
      const id = state.page.split('/')[1];
      let attempt = await api('/attempts/' + id);
      if (version !== routeVersion) return;
      const drafts = readLocal('drafts-' + id, {});
      state.drafts = typeof drafts === 'object' ? drafts : {};
      const index = attempt.items[number] ? number : resumeIndex(attempt);
      if (!attempt.items[state.reviewIndex]?.weights) {
        state.reviewIndex = -1;
        attempt = await openStudy(attempt, index);
      }
      if (version !== routeVersion) return;
      setAttempt(attempt, { index });
      if (!attempt.finished) storeLocal('cat-index-' + id, index);
    } else {
      const [activity, topics] = await Promise.all([
        api(state.page === 'riwayat' ? '/activity?view=history' : '/activity'),
        ['home', 'belajar'].includes(state.page) || state.page.startsWith('materi/') ? api('/topics') : state.topics,
      ]);
      if (version !== routeVersion) return;
      Object.assign(state, { activity, topics });
    }
  } catch (error) {
    if (version !== routeVersion) return;
    state.loadError = error.message;
    if (error.status === 401) showError(error);
  } finally {
    if (version === routeVersion) {
      state.loading = false;
      render();
      document.querySelector('#main')?.focus({ preventScroll: true });
      const review = document.getElementById('review-' + number);
      if (review) {
        review.open = true;
        review.querySelector('summary').focus({ preventScroll: true });
        review.scrollIntoView({ block: 'start' });
      }
    }
  }
}

function openDialog(title, body) {
  if (dialog.open) dialog.close();
  dialog.innerHTML = `<div class="dialog-wrap">
    <header><h2 id="dialog-title">${title}</h2><button type="button" class="plain close-dialog" data-action="close" aria-label="Tutup">${icon('close', 21)}</button></header>
    ${body}</div>`;
  dialog.showModal();
}

function closeDialog() {
  if (dialog.open) dialog.close();
}

function confirmDialog(title, message, action, label, value, final = false) {
  openDialog(title, `<p>${message}</p><div class="dialog-actions">${button('close', 'Batal', { variant: 'secondary' })}
    ${button(action, label, { value, variant: final ? 'danger' : 'primary' })}</div>`);
}

function studySetup(config) {
  const available = studyQuestionCount(config.category, config.topic);
  const size = Math.min(state.activity.maxStudyQuestions, available);
  openDialog(`Mulai latihan ${config.category}`, `
    <p>${config.topic
      ? `<strong>${esc(config.topic)}</strong> · Waktu terus berjalan saat membaca pembahasan atau menutup halaman. Sesi berakhir otomatis saat waktu habis. Hanya jawaban yang sudah diperiksa yang dinilai.`
      : 'Campuran · Pilih nomor mana saja tanpa batas waktu. Waktu per soal dijeda saat pindah nomor. Tekan Periksa jawaban untuk mengunci pilihan dan melihat pembahasan.'}</p>
    <form id="study-form" data-config="${esc(JSON.stringify(config))}">
      ${countField(size)}
      ${config.topic ? '<p>Batas waktu <strong><output id="time-limit"></output></strong></p>' : ''}
      <label class="check-row"><input type="checkbox" name="showTotal"><span><strong>Tampilkan total durasi jawaban</strong><small>Jumlah durasi dari soal yang sudah dijawab.</small></span></label>
      <div class="dialog-actions">${button('close', 'Batal', { variant: 'secondary' })}<button class="btn primary" type="submit">Mulai latihan ${icon('arrow', 18)}</button></div>
    </form>`);
  if (config.topic) {
    const count = dialog.querySelector('[name="count"]');
    const limit = dialog.querySelector('#time-limit');
    const updateLimit = () => {
      const seconds = practiceDurationMs(config.category, count.valueAsNumber) / 1000;
      const minutes = Math.floor(seconds / 60);
      limit.value = count.validity.valid
        ? [minutes && `${minutes} menit`, seconds % 60 && `${seconds % 60} detik`].filter(Boolean).join(' ')
        : '—';
    };
    count.addEventListener('input', updateLimit);
    updateLimit();
  }
}

function countField(size) {
  return `<label><span>Jumlah soal (maksimal <span data-count-max>${size}</span>)</span>
    <input type="number" inputmode="numeric" name="count" min="1" max="${size}" step="1" required value="${size}">
  </label>`;
}

function freeSetup(category) {
  const topics = state.topics.filter(item => item.category === category);
  const size = Math.min(state.activity.maxStudyQuestions, studyQuestionCount(category));
  openDialog(`Latihan Bebas ${category}`, `
    <p>Pilih nomor mana saja saat mengerjakan. Hanya jawaban yang sudah diperiksa yang masuk skor.</p>
    <form id="free-form" data-category="${category}">
      <label>Topik<select name="topic"><option value="">Campuran ${category}</option>
        ${topics.map(({ topic, count }) => `<option value="${esc(topic)}">${esc(topic)} (${count} soal)</option>`).join('')}
      </select></label>
      ${countField(size)}
      <div class="dialog-actions">${button('close', 'Batal', { variant: 'secondary' })}<button class="btn primary" type="submit">Mulai latihan ${icon('arrow', 18)}</button></div>
    </form>`);
}

function questionEditor(item) {
  const weights = item?.weights || [5, 4, 3, 2, 1];
  openDialog(item ? 'Edit soal' : 'Tambah soal', `<form id="question-form" data-id="${esc(item?.id)}">
    <div class="form-grid"><label>Kategori<select name="category">${sections.map(category => `<option ${category === item?.category ? 'selected' : ''}>${category}</option>`).join('')}</select></label>
    <label>Rujukan<select name="source">${Object.entries(sourceNames).map(([key, label]) => `<option value="${key}" ${key === (item?.source || 'Mandiri') ? 'selected' : ''}>${label}</option>`).join('')}</select></label></div>
    <label>Tautan rujukan (opsional)<input name="referenceUrl" type="url" value="${esc(item?.reference_url)}" maxlength="512" placeholder="https://"></label>
    <label>Topik<input name="topic" list="topic-suggestions" value="${esc(item?.topic)}" required maxlength="80" placeholder="Contoh: Nasionalisme"></label>
    <datalist id="topic-suggestions"></datalist>
    <div class="form-field"><label for="editor-prompt">Pertanyaan</label><textarea id="editor-prompt" name="prompt" rows="3" required maxlength="2200">${esc(item?.prompt)}</textarea></div>
    <div id="diagram-field" class="form-field">
      <label for="editor-image">Diagram PNG</label>
      <input id="editor-image" name="imagePath" value="${esc(item?.image_path)}" maxlength="93" placeholder="/figural/nama-soal.png" aria-describedby="diagram-hint">
      <small id="diagram-hint">Gunakan PNG yang sudah diterbitkan. Sesuaikan urutan pilihan A–E dengan gambar.</small>
      <div id="diagram-preview"></div>
    </div>
    <fieldset class="form-options"><legend>Pilihan jawaban</legend>
      ${Array.from(letters, (letter, index) => `<label><span>${letter}</span><input name="option${index}" aria-label="Pilihan ${letter}" value="${esc(item?.options[index])}" required maxlength="850">
        <select class="tkp-weight" name="weight${index}" aria-label="Bobot pilihan ${letter}">${[1, 2, 3, 4, 5].map(weight =>
          `<option ${weight === (weights[index] || 5 - index) ? 'selected' : ''}>${weight}</option>`).join('')}</select></label>`).join('')}
    </fieldset>
    <label class="key-field">Kunci jawaban<select name="key">${Array.from(letters, (letter, index) => `<option value="${index}" ${weights[index] === 5 ? 'selected' : ''}>${letter}</option>`).join('')}</select></label>
    <p class="field-hint tkp-hint">Gunakan setiap bobot 1–5 tepat sekali. Bobot 5 untuk respons terbaik.</p>
    <div class="form-field"><label for="editor-explanation">Pembahasan</label><textarea id="editor-explanation" name="explanation" rows="6" required maxlength="2200" placeholder="Jelaskan konsep dari awal, uraikan tiap langkah, lalu tunjukkan mengapa pilihan lain kurang tepat. Pisahkan langkah dengan baris baru.">${esc(item?.explanation)}</textarea></div>
    <div class="dialog-actions">${button('close', 'Batal', { variant: 'secondary' })}<button class="btn primary" type="submit">Simpan soal ${icon('check', 18)}</button></div>
  </form>`);
  updateEditor();
  const { topic, imagePath } = dialog.querySelector('form').elements;
  function updateDiagram() {
    imagePath.required = needsDiagram(topic.value);
    dialog.querySelector('#diagram-field').hidden = !imagePath.required && !item?.image_path && !imagePath.value;
    const path = imagePath.value.trim();
    dialog.querySelector('#diagram-preview').innerHTML = isDiagramPath(path) ? questionImage(path) : '';
  }
  topic.addEventListener('input', updateDiagram);
  imagePath.addEventListener('input', updateDiagram);
  updateDiagram();
}

function updateEditor() {
  const form = document.querySelector('#question-form');
  const category = form.elements.category.value;
  form.classList.toggle('tkp-form', category === 'TKP');
  const original = Object.keys(info[category].topics);
  const bank = state.questions.filter(question => question.category === category).map(question => question.topic);
  form.querySelector('datalist').innerHTML = [...new Set([...original, ...bank])].map(topic => `<option value="${esc(topic)}"></option>`).join('');
}

function importEditor() {
  openDialog('Impor soal', `<form id="import-form">
    <label>File JSON<input type="file" name="questionsFile" accept=".json,application/json" aria-describedby="import-hint" required></label>
    <p id="import-hint">Unggah sampai 500 soal sekaligus, maksimal 512 KB. Soal yang sudah ada akan dilewati. Untuk figural dan Penalaran Matriks, isi <code>imagePath</code> dengan alamat PNG yang sudah tersedia di /figural/.</p>
    <div class="dialog-actions">
      <a class="btn secondary" href="/contoh-impor-soal.json" download>Unduh contoh JSON</a>
      <button class="btn primary" type="submit">Impor soal</button>
    </div>
  </form>`);
}

function focusQuestion() {
  document.getElementById('question-title')?.focus({ preventScroll: true });
  if (window.scrollY > 100) window.scrollTo(0, 0);
}

function countdown() {
  return `<div class="timer" role="timer" aria-label="Sisa waktu" title="Sisa waktu">${icon('clock', 20)} <span id="countdown">${timeLeft()}</span></div>`;
}

function timeLeft() {
  const seconds = Math.max(0, Math.ceil((state.attempt.deadline - Date.now() - state.skew) / 1000));
  return `${String(Math.floor(seconds / 3600)).padStart(2, '0')}:${String(Math.floor(seconds % 3600 / 60)).padStart(2, '0')}:${String(seconds % 60).padStart(2, '0')}`;
}

function paintClocks() {
  if (!state.attempt || state.attempt.finished) return;
  const now = Date.now() + state.skew;
  const countdownClock = document.querySelector('#countdown');
  const studyClock = document.querySelector('#study-clock');
  if (countdownClock) {
    countdownClock.textContent = timeLeft();
    const { mode, deadline, started } = state.attempt;
    const warningMs = mode === 'study' ? Math.min(300_000, (deadline - started) / 5) : 300_000;
    countdownClock.parentElement.classList.toggle('urgent', deadline - now < warningMs);
  }
  if (studyClock) {
    const item = state.attempt.items[state.index];
    if (!item.answer && item.opened != null) studyClock.textContent = duration(Math.max(0, now - item.opened));
  }
}

setInterval(async () => {
  paintClocks();
  const attempt = state.attempt;
  if (!attempt || attempt.finished || attempt.deadline == null || expiryRequested || busy
      || Date.now() + state.skew < attempt.deadline) return;
  expiryRequested = true;
  try {
    const result = await api('/attempts/' + attempt.id);
    if (state.attempt?.id !== attempt.id) return;
    closeDialog();
    if (result.finished && state.reviewIndex >= 0) {
      state.reviewIndex = -1;
      history.replaceState(null, '', '#' + state.page);
    }
    setAttempt(result);
    render();
    if (result.finished) window.scrollTo(0, 0);
  } catch (error) {
    showError(error);
    setTimeout(() => { expiryRequested = false; }, 10000);
  }
}, 500);

async function start(config) {
  const attempt = await api('/attempts', config);
  closeDialog();
  go('sesi/' + attempt.id);
}

async function handleAuth(request) {
  const { user } = await request;
  state.user = user;
  go(user.role === 'admin' ? 'admin' : 'home');
}

async function mutateSession(action, body = {}, focus = '') {
  const attempt = state.attempt;
  const next = await api(`/attempts/${attempt.id}/${action}`, body);
  if (state.attempt?.id !== attempt.id) return;
  const index = state.index;
  setAttempt(next, { index });
  if (next.finished) {
    closeDialog();
    window.scrollTo(0, 0);
  }
  render();
  if (focus) document.querySelector(focus)?.focus({ preventScroll: true });
  if (action === 'answer' && hasImmediateFeedback(next) && !next.finished) {
    saveDraft(next, index, null);
    document.querySelector('.explanation')?.scrollIntoView({ block: 'nearest' });
  }
}

async function refreshBank(message, showNewest = false) {
  const data = await api('/admin/questions');
  Object.assign(state, data);
  if (showNewest) {
    state.bankPage = 1;
    state.filter = { query: '', category: '', source: '', active: '' };
  }
  closeDialog();
  render();
  flash(message);
}

const actions = {
  close: closeDialog,
  retry: loadRoute,
  password() {
    const input = document.querySelector('#login-form input[name="password"]');
    input.type = input.type === 'password' ? 'text' : 'password';
    document.querySelector('.password-toggle').setAttribute('aria-label', input.type === 'password' ? 'Tampilkan kata sandi' : 'Sembunyikan kata sandi');
  },
  demo: role => handleAuth(api('/demo', { role })),
  async logout() {
    await api('/logout', {});
    state.user = null;
    state.attempt = null;
    state.activity = emptyActivity();
    routeVersion++;
    closeDialog();
    history.replaceState(null, '', location.pathname);
    render();
  },
  'study-setup': config => studySetup(JSON.parse(config)),
  'study-settings': () => openDialog('Ubah batas soal latihan', `
    <form id="study-settings-form">
      <label>Jumlah maksimum soal per sesi
        <input type="number" name="maxStudyQuestions" min="1" max="${Number.MAX_SAFE_INTEGER}" step="1" required value="${state.maxStudyQuestions}">
      </label>
      <p>Berlaku untuk latihan topik dan campuran yang baru dimulai. Jumlah soal mengikuti ketersediaan bank soal.</p>
      <div class="dialog-actions">${button('close', 'Batal', { variant: 'secondary' })}<button class="btn primary" type="submit">Simpan batas</button></div>
    </form>`),
  'cat-setup': () => confirmDialog('Mulai simulasi CAT?', 'Hitung mundur 100 menit dimulai segera. Kamu dapat kembali ke sesi ini kapan saja sebelum waktunya habis.', 'cat-start', 'Mulai sekarang'),
  'cat-start': () => start({ mode: 'cat' }),
  'subtest-setup'(category) {
    const minutes = state.activity.subtestMinutes[category];
    confirmDialog(`Mulai subtes ${category}?`, `${info[category].count} soal dalam ${minutes} menit. Waktu mulai berjalan setelah subtes dibuka dan tetap berjalan saat halaman ditutup.`,
      'subtest-start', 'Mulai subtes', category);
  },
  'subtest-start': category => start({ mode: 'subtest', category }),
  'free-setup': category => freeSetup(category),
  'cat-history-filter'(category) {
    state.catCategory = category;
    history.replaceState(null, '', '#riwayat' + categoryQuery(category));
    for (const control of document.querySelectorAll('.history-filter')) {
      control.setAttribute('aria-pressed', String(control.dataset.value === category));
    }
    document.querySelector('#cat-history-list').innerHTML = catHistoryList();
  },
  'toggle-palette'() {
    state.palette = !state.palette;
    const palette = document.querySelector('#palette');
    palette.classList.toggle('expanded', state.palette);
    palette.querySelector('button').setAttribute('aria-expanded', String(state.palette));
  },
  async jump(value) {
    const index = Number(value);
    const attempt = state.attempt;
    if (!attempt.items[index]) return;
    const updated = await openStudy(attempt, index);
    if (state.attempt !== attempt) return;
    state.palette = false;
    storeLocal('cat-index-' + attempt.id, index);
    if (location.hash.includes('?nomor=')) history.replaceState(null, '', '#' + state.page);
    setAttempt(updated, { index });
    render();
    focusQuestion();
  },
  mark() {
    const index = state.index;
    state.flags = state.flags.includes(index) ? state.flags.filter(flag => flag !== index) : [...state.flags, index];
    storeLocal('cat-flags-' + state.attempt.id, state.flags);
    render();
    document.querySelector('.mark-button')?.focus({ preventScroll: true });
  },
  async choice(value) {
    const choice = Number(value);
    if (!hasImmediateFeedback(state.attempt)) return mutateSession('answer', { index: state.index, choice }, `[data-action="choice"][data-value="${choice}"]`);
    state.choice = choice;
    saveDraft(state.attempt, state.index, choice);
    const current = document.querySelector('.number.current');
    if (!current.classList.contains('pending')) {
      current.classList.add('pending');
      current.setAttribute('aria-label', current.getAttribute('aria-label') + ', belum diperiksa');
    }
    document.querySelectorAll('[data-action="choice"]').forEach(option => {
      const selected = Number(option.dataset.value) === choice;
      option.classList.toggle('selected', selected);
      option.setAttribute('aria-pressed', String(selected));
    });
    document.querySelector('[data-action="study-answer"]').disabled = false;
  },
  'study-answer': () => mutateSession('answer', { index: state.index, choice: state.choice }, '.explanation'),
  'finish-setup'() {
    const { answered, size, items } = state.attempt;
    const pending = items.filter((item, i) => !item.answer && state.drafts[i] != null).length;
    const warning = pending ? `Ada ${pending} pilihan yang belum diperiksa dan akan dihitung kosong.` : 'Sesi ini akan ditutup dan hasilnya ditampilkan.';
    confirmDialog('Akhiri sesi?', `${answered} dari ${size} soal sudah dijawab. ${warning}`, 'finish', 'Akhiri dan lihat hasil', undefined, true);
  },
  finish: () => mutateSession('finish'),
  'bank-page'(value) {
    state.bankPage = Number(value);
    document.querySelector('#bank-rows').innerHTML = bankRows();
    document.querySelector('.bank-section')?.scrollIntoView({ block: 'start' });
  },
  'add-question': () => questionEditor(null),
  'import-questions': importEditor,
  'edit-question': id => questionEditor(state.questions.find(item => item.id === id)),
  'active-setup'(id) {
    const item = state.questions.find(question => question.id === id);
    if (!item.active) return actions['change-active'](id);
    confirmDialog('Arsipkan soal?', 'Soal ini dikeluarkan dari latihan dan paket CAT berikutnya. Kamu dapat mengaktifkannya lagi dari bank soal.', 'change-active', 'Arsipkan', id, true);
  },
  async 'change-active'(id) {
    const item = state.questions.find(question => question.id === id);
    await api('/admin/questions/' + id, { active: !item.active }, 'PATCH');
    return refreshBank(item.active ? 'Soal diarsipkan.' : 'Soal diaktifkan.');
  },
  'rotate-setup': () => confirmDialog('Rotasi paket CAT?', 'Paket berikutnya akan disusun ulang dari soal aktif. Simulasi yang sedang berjalan memakai paket yang sudah dimulai.', 'rotate', 'Rotasi paket'),
  async rotate() {
    const { pack } = await api('/admin/rotate', {});
    state.pack = pack;
    closeDialog();
    render();
    flash('Paket CAT baru siap digunakan.');
  },
};

async function perform(element, work) {
  if (busy) return;
  busy = true;
  try {
    element?.setAttribute('aria-busy', 'true');
    dialog.querySelector('.dialog-error')?.remove();
    await work();
  } catch (error) {
    showError(error);
  } finally {
    element?.removeAttribute('aria-busy');
    busy = false;
  }
}

document.addEventListener('click', event => {
  const skipLink = event.target.closest('.skip-link');
  if (skipLink) {
    event.preventDefault();
    document.querySelector('#main')?.focus();
    return;
  }
  const control = event.target.closest('[data-action]');
  if (!control || control.disabled || !actions[control.dataset.action]) return;
  perform(control, () => actions[control.dataset.action](control.dataset.value));
});

document.addEventListener('submit', event => {
  const form = event.target;
  if (!['login-form', 'study-form', 'free-form', 'study-settings-form', 'question-form', 'import-form'].includes(form.id)) return;
  event.preventDefault();
  const data = new FormData(form);
  perform(event.submitter, async () => {
    if (form.id === 'login-form') return handleAuth(api('/login', Object.fromEntries(data)));
    if (form.id === 'study-form') return start({ ...JSON.parse(form.dataset.config), mode: 'study', count: Number(data.get('count')), showTotal: data.has('showTotal') });
    if (form.id === 'free-form') return start({ mode: 'free', count: Number(data.get('count')), category: form.dataset.category, topic: data.get('topic') });
    if (form.id === 'study-settings-form') {
      const { maxStudyQuestions } = await api('/admin/study-settings', { maxStudyQuestions: Number(data.get('maxStudyQuestions')) }, 'PATCH');
      state.maxStudyQuestions = maxStudyQuestions;
      closeDialog();
      render();
      document.querySelector('[data-action="study-settings"]')?.focus({ preventScroll: true });
      return flash('Batas soal latihan disimpan.');
    }
    if (form.id === 'import-form') {
      const file = data.get('questionsFile');
      if (file.size > 512 * 1024) throw new Error('Ukuran file maksimal 512 KB.');
      const { added, duplicates } = await api('/admin/questions/import', file);
      const message = `${added} soal ditambahkan.${duplicates ? ` ${duplicates} duplikat dilewati.` : ''}`;
      return refreshBank(message, added > 0);
    }
    const id = form.dataset.id;
    const input = Object.fromEntries(['category', 'source', 'referenceUrl', 'topic', 'prompt', 'explanation'].map(key => [key, data.get(key)]));
    input.imagePath = data.get('imagePath').trim() || null;
    input.options = Array.from(letters, (_, index) => data.get('option' + index));
    input.weights = Array.from(letters, (_, index) => input.category === 'TKP' ? Number(data.get('weight' + index)) : index === Number(data.get('key')) ? 5 : 0);
    await api('/admin/questions' + (id ? '/' + id : ''), input, id ? 'PATCH' : 'POST');
    return refreshBank(id ? 'Perubahan soal disimpan.' : 'Soal baru ditambahkan.', !id);
  });
});

document.addEventListener('input', event => {
  const filters = { 'bank-query': 'query', 'bank-category': 'category', 'bank-source': 'source', 'bank-active': 'active' };
  const field = filters[event.target.id];
  if (!field) return;
  state.filter[field] = event.target.value;
  state.bankPage = 1;
  document.querySelector('#bank-rows').innerHTML = bankRows();
});

document.addEventListener('change', event => {
  const form = event.target.form;
  if (form?.id === 'free-form' && event.target.name === 'topic') {
    const size = Math.min(state.activity.maxStudyQuestions, studyQuestionCount(form.dataset.category, event.target.value));
    const input = form.elements.count;
    input.value = input.value === input.max ? size : Math.min(size, Number(input.value) || size);
    input.max = size;
    form.querySelector('[data-count-max]').textContent = size;
  }
  if (event.target.name === 'category' && event.target.form?.id === 'question-form') updateEditor();
});

window.addEventListener('hashchange', loadRoute);

async function init() {
  try {
    const session = await api('/session');
    Object.assign(state, session);
    if (state.user) return loadRoute();
  } catch (error) {
    flash(error.message, true);
  }
  state.loading = false;
  render();
}
init();
