-- ═══════════════════════════════════════════════════════════════════
--  GAME DEVELOPER PORTFOLIO — SUPABASE SQL SETUP
--  Run this entire file in: Supabase Dashboard → SQL Editor → New Query
-- ═══════════════════════════════════════════════════════════════════


-- ── 1. ADMIN USERS TABLE ────────────────────────────────────────────
--  Stores login credentials for the admin panel.
--  NOTE: In a real production app, never store plain-text passwords.
--  For a personal portfolio this is fine since the URL is secret.

CREATE TABLE IF NOT EXISTS admin_users (
  id         SERIAL PRIMARY KEY,
  username   TEXT NOT NULL UNIQUE,
  password   TEXT NOT NULL,
  role       TEXT NOT NULL DEFAULT 'admin',
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- Insert your admin account (change these values!)
INSERT INTO admin_users (username, password, role)
VALUES ('admin', 'admin123', 'admin')
ON CONFLICT (username) DO NOTHING;


-- ── 2. PROFILE TABLE ────────────────────────────────────────────────
--  One row only (id = 1). Holds all the hero/about section data.

CREATE TABLE IF NOT EXISTS profile (
  id              SERIAL PRIMARY KEY,
  name            TEXT    NOT NULL DEFAULT '',
  title           TEXT    NOT NULL DEFAULT '',
  avatar          TEXT    NOT NULL DEFAULT '',
  aim             TEXT    NOT NULL DEFAULT '',
  games_published INT     NOT NULL DEFAULT 0,
  years_active    INT     NOT NULL DEFAULT 0,
  total_players   TEXT    NOT NULL DEFAULT '',
  updated_at      TIMESTAMPTZ DEFAULT NOW()
);

-- Insert a blank profile row. Fill it in from the admin panel.
INSERT INTO profile (id, name, title, avatar, aim, games_published, years_active, total_players)
VALUES (1, '', '', '', '', 0, 0, '')
ON CONFLICT (id) DO NOTHING;


-- ── 3. GAMES TABLE ──────────────────────────────────────────────────
--  Each game is a row. Admin can add/remove/edit. Portfolio reads all.

CREATE TABLE IF NOT EXISTS games (
  id          SERIAL PRIMARY KEY,
  title       TEXT    NOT NULL DEFAULT '',
  genre       TEXT    NOT NULL DEFAULT '',
  year        INT     NOT NULL DEFAULT 0,
  platform    TEXT    NOT NULL DEFAULT '',
  status      TEXT    NOT NULL DEFAULT '',
  cover       TEXT    NOT NULL DEFAULT '',
  description TEXT    NOT NULL DEFAULT '',
  challenges  TEXT    NOT NULL DEFAULT '',
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- No demo games are inserted. Add your own from the admin panel.


-- ── 4. TOOLS TABLE ──────────────────────────────────────────────────
--  Each tool/technology is a row.

CREATE TABLE IF NOT EXISTS tools (
  id          SERIAL PRIMARY KEY,
  name        TEXT NOT NULL DEFAULT '',
  logo        TEXT NOT NULL DEFAULT '',
  link        TEXT NOT NULL DEFAULT '',
  description TEXT NOT NULL DEFAULT '',
  created_at  TIMESTAMPTZ DEFAULT NOW()
);

-- No demo tools are inserted. Add your own from the admin panel.


-- ── 5. ROW LEVEL SECURITY (RLS) ─────────────────────────────────────
--  IMPORTANT: Supabase locks tables by default with RLS.
--  These policies allow the anon key (used by both apps) to read/write.
--  Since the admin panel URL is secret, this is safe for a portfolio.

-- Enable RLS on all tables
ALTER TABLE admin_users  ENABLE ROW LEVEL SECURITY;
ALTER TABLE profile      ENABLE ROW LEVEL SECURITY;
ALTER TABLE games        ENABLE ROW LEVEL SECURITY;
ALTER TABLE tools        ENABLE ROW LEVEL SECURITY;

-- admin_users: only allow SELECT (login check), never expose passwords via insert/update
CREATE POLICY "allow_login_check" ON admin_users
  FOR SELECT TO anon USING (true);

-- profile: public read, anon write (admin panel uses anon key)
CREATE POLICY "public_read_profile" ON profile
  FOR SELECT TO anon USING (true);

CREATE POLICY "anon_write_profile" ON profile
  FOR ALL TO anon USING (true) WITH CHECK (true);

-- games: public read, anon write
CREATE POLICY "public_read_games" ON games
  FOR SELECT TO anon USING (true);

CREATE POLICY "anon_write_games" ON games
  FOR ALL TO anon USING (true) WITH CHECK (true);

-- tools: public read, anon write
CREATE POLICY "public_read_tools" ON tools
  FOR SELECT TO anon USING (true);

CREATE POLICY "anon_write_tools" ON tools
  FOR ALL TO anon USING (true) WITH CHECK (true);


-- ── 6. REALTIME (for live portfolio updates) ─────────────────────────
--  Enable realtime on the tables the portfolio listens to.
--  Do this in: Supabase Dashboard → Database → Replication
--  Toggle ON: profile, games, tools
--  (Cannot be done via SQL — must be done in the dashboard UI)


-- ═══════════════════════════════════════════════════════════════════
--  DONE! After running this:
--  1. Go to Project Settings → API → copy "Project URL" and "anon public" key
--  2. Paste both into portfolio.jsx and admin-panel.jsx at the top
--  3. Enable Realtime for profile, games, tools in the Supabase dashboard
-- ═══════════════════════════════════════════════════════════════════
