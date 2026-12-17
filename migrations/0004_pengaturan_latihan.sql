CREATE TABLE study_settings (
  id INTEGER PRIMARY KEY CHECK (id = 1),
  max_questions INTEGER NOT NULL CHECK (typeof(max_questions) = 'integer' AND max_questions > 0)
);

INSERT INTO study_settings(id, max_questions) VALUES (1, 10);
