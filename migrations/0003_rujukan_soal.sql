CREATE TABLE questions_with_references (
  id TEXT PRIMARY KEY,
  category TEXT NOT NULL CHECK (category IN ('TWK', 'TIU', 'TKP')),
  topic TEXT NOT NULL,
  source TEXT NOT NULL CHECK (source IN ('2024', '2026', 'Tryout', 'Mandiri')),
  prompt TEXT NOT NULL,
  options TEXT NOT NULL CHECK (json_valid(options)),
  weights TEXT NOT NULL CHECK (json_valid(weights)),
  explanation TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1 CHECK (active IN (0, 1)),
  created INTEGER NOT NULL DEFAULT (unixepoch() * 1000),
  reference_url TEXT
);

INSERT INTO questions_with_references
  (id, category, topic, source, prompt, options, weights, explanation, active, created)
SELECT id, category, topic, source, prompt, options, weights, explanation, active, created
FROM questions;

DROP TABLE questions;
ALTER TABLE questions_with_references RENAME TO questions;

UPDATE questions SET reference_url =
  CASE source
    WHEN '2024' THEN 'https://jdih.menpan.go.id/dokumen-hukum/keputusan-menteri-pendayagunaan-aparatur-negara-dan-reformasi-birokrasi-nomor-321-tahun-2024-tentang-1851'
    WHEN '2026' THEN 'https://data-jdih.menpan.go.id/dokumen/2026kepmenpanrb674.pdf'
  END
WHERE id GLOB 'twk-[0-9][0-9][0-9]' OR id GLOB 'tiu-[0-9][0-9][0-9]' OR id GLOB 'tkp-[0-9][0-9][0-9]';
