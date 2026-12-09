CREATE TABLE users (
  id   BIGINT PRIMARY KEY,
  name TEXT NOT NULL
);

CREATE TABLE user_extensions (
  user_id  BIGINT PRIMARY KEY REFERENCES users(id),
  nickname TEXT NOT NULL,
  bio      TEXT NOT NULL
);
