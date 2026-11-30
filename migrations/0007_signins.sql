-- One row per completed browser sign-in, kept for good. Cloudflare Access drops its own log within
-- days and the Worker's request log never names the person, so "has this person ever signed in,
-- when, from where" had no answer a week later.
CREATE TABLE signins (
  email   TEXT NOT NULL,
  at      TEXT NOT NULL,
  country TEXT,
  city    TEXT,
  ua      TEXT
);
CREATE INDEX signins_email ON signins (email, at);
