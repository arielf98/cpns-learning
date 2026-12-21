-- Verifikasi skema produksi yang dibutuhkan aplikasi tanpa membaca data peserta.
SELECT category, topic, prompt, options, weights, explanation, active, reference_url, image_path
FROM questions LIMIT 0;
SELECT role, mode, questions, answers, opened, started, deadline, finished
FROM attempts LIMIT 0;
SELECT max_questions FROM study_settings LIMIT 0;
