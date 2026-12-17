CREATE TABLE users (
  role TEXT PRIMARY KEY CHECK (role IN ('admin', 'user')),
  email TEXT NOT NULL UNIQUE COLLATE NOCASE,
  name TEXT NOT NULL,
  salt TEXT NOT NULL,
  verifier TEXT NOT NULL,
  login_count INTEGER NOT NULL DEFAULT 0,
  last_login INTEGER
);

CREATE TABLE sessions (
  token TEXT PRIMARY KEY,
  role TEXT NOT NULL REFERENCES users(role),
  expires INTEGER NOT NULL
);

CREATE TABLE login_windows (
  client TEXT PRIMARY KEY,
  since INTEGER NOT NULL,
  hits INTEGER NOT NULL
);

CREATE TABLE questions (
  id TEXT PRIMARY KEY,
  category TEXT NOT NULL CHECK (category IN ('TWK', 'TIU', 'TKP')),
  topic TEXT NOT NULL,
  source TEXT NOT NULL CHECK (source IN ('2024', '2026', 'Mandiri')),
  prompt TEXT NOT NULL,
  options TEXT NOT NULL CHECK (json_valid(options)),
  weights TEXT NOT NULL CHECK (json_valid(weights)),
  explanation TEXT NOT NULL,
  active INTEGER NOT NULL DEFAULT 1 CHECK (active IN (0, 1)),
  created INTEGER NOT NULL DEFAULT (unixepoch() * 1000)
);

CREATE TABLE cat_pack (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  ids TEXT NOT NULL CHECK (json_valid(ids)),
  revision INTEGER NOT NULL DEFAULT 1,
  rotated INTEGER NOT NULL
);

CREATE TABLE attempts (
  id TEXT PRIMARY KEY,
  role TEXT NOT NULL REFERENCES users(role),
  mode TEXT NOT NULL CHECK (mode IN ('cat', 'study')),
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

CREATE UNIQUE INDEX attempts_active_cat ON attempts(role) WHERE mode = 'cat' AND finished IS NULL;
CREATE INDEX attempts_role_finished ON attempts(role, finished);
