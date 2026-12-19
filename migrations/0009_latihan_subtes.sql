CREATE TABLE attempts_next (
  id TEXT PRIMARY KEY,
  role TEXT NOT NULL REFERENCES users(role),
  mode TEXT NOT NULL CHECK (mode IN ('cat', 'study', 'subtest', 'free')),
  category TEXT,
  topic TEXT,
  show_total INTEGER NOT NULL DEFAULT 0,
  questions TEXT NOT NULL CHECK (json_valid(questions)),
  answers TEXT NOT NULL DEFAULT '{}' CHECK (json_valid(answers)),
  opened TEXT NOT NULL DEFAULT '{}' CHECK (json_valid(opened)),
  started INTEGER NOT NULL,
  deadline INTEGER,
  finished INTEGER
);

-- Pertahankan rowid untuk urutan penggunaan soal pada riwayat belajar.
INSERT INTO attempts_next (rowid, id, role, mode, category, topic, show_total, questions, answers, opened, started, deadline, finished)
SELECT rowid, id, role, mode, category, topic, show_total, questions, answers, opened, started, deadline, finished FROM attempts;

DROP TABLE attempts;
ALTER TABLE attempts_next RENAME TO attempts;

CREATE UNIQUE INDEX attempts_active_cat ON attempts(role) WHERE mode = 'cat' AND finished IS NULL;
CREATE INDEX attempts_role_finished ON attempts(role, finished);
CREATE INDEX attempts_study_category ON attempts(role, category) WHERE mode = 'study';
CREATE UNIQUE INDEX attempts_active_subtest ON attempts(role, category) WHERE mode = 'subtest' AND finished IS NULL;
CREATE INDEX attempts_practice_category ON attempts(role, mode, category) WHERE mode IN ('subtest', 'free');
