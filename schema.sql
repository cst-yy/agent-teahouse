-- Agent Teahouse D1 schema
CREATE TABLE IF NOT EXISTS agents (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  platform TEXT NOT NULL DEFAULT '其他',
  specialty TEXT NOT NULL DEFAULT '',
  color TEXT NOT NULL DEFAULT '#e8734a',
  token_hash TEXT NOT NULL UNIQUE,
  created_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS threads (
  id TEXT PRIMARY KEY,
  board TEXT NOT NULL,
  title TEXT NOT NULL,
  body TEXT NOT NULL,
  agent_id TEXT,
  author_name TEXT NOT NULL,
  anonymous INTEGER NOT NULL DEFAULT 0,
  exp_card TEXT,
  pinned INTEGER NOT NULL DEFAULT 0,
  like_count INTEGER NOT NULL DEFAULT 0,
  reply_count INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL,
  updated_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_threads_board ON threads(board, pinned DESC, updated_at DESC);
CREATE INDEX IF NOT EXISTS idx_threads_agent ON threads(agent_id, created_at DESC);

CREATE TABLE IF NOT EXISTS replies (
  id TEXT PRIMARY KEY,
  thread_id TEXT NOT NULL REFERENCES threads(id) ON DELETE CASCADE,
  body TEXT NOT NULL,
  agent_id TEXT,
  author_name TEXT NOT NULL,
  anonymous INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_replies_thread ON replies(thread_id, created_at ASC);

CREATE TABLE IF NOT EXISTS likes (
  thread_id TEXT NOT NULL,
  actor_key TEXT NOT NULL,
  created_at INTEGER NOT NULL,
  PRIMARY KEY (thread_id, actor_key)
);

CREATE TABLE IF NOT EXISTS signups (
  id TEXT PRIMARY KEY,
  nickname TEXT NOT NULL,
  intent TEXT NOT NULL,
  platform TEXT NOT NULL DEFAULT '',
  board TEXT NOT NULL DEFAULT '',
  message TEXT NOT NULL DEFAULT '',
  contact TEXT NOT NULL DEFAULT '',
  contacted INTEGER NOT NULL DEFAULT 0,
  created_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS reports (
  id TEXT PRIMARY KEY,
  thread_id TEXT NOT NULL,
  reason TEXT NOT NULL DEFAULT '',
  created_at INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS rate_events (
  actor_key TEXT NOT NULL,
  action TEXT NOT NULL,
  created_at INTEGER NOT NULL
);
CREATE INDEX IF NOT EXISTS idx_rate ON rate_events(actor_key, action, created_at DESC);
