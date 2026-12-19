-- 001_init.sql
-- Skema awal database Literasi Minang (PostgreSQL + pgvector)
CREATE EXTENSION IF NOT EXISTS vector;

CREATE TABLE IF NOT EXISTS regions (
    id          SERIAL PRIMARY KEY,
    slug        TEXT NOT NULL UNIQUE,
    name        TEXT NOT NULL,
    type        TEXT NOT NULL CHECK (type IN ('kabupaten', 'kota')),
    capital     TEXT,
    description TEXT
);

CREATE TABLE IF NOT EXISTS categories (
    id    SERIAL PRIMARY KEY,
    slug  TEXT NOT NULL UNIQUE,
    label TEXT NOT NULL
);

CREATE TABLE IF NOT EXISTS places (
    id          SERIAL PRIMARY KEY,
    region_id   INTEGER NOT NULL REFERENCES regions(id) ON DELETE CASCADE,
    category_id INTEGER REFERENCES categories(id) ON DELETE SET NULL,
    slug        TEXT NOT NULL,
    name        TEXT NOT NULL,
    summary     TEXT,
    photo_url   TEXT,
    model_url   TEXT,
    icon_url    TEXT,
    attribution TEXT,
    UNIQUE (region_id, slug)
);

CREATE TABLE IF NOT EXISTS corpus_chunks (
    id         BIGSERIAL PRIMARY KEY,
    region_id  INTEGER REFERENCES regions(id) ON DELETE CASCADE,
    place_id   INTEGER REFERENCES places(id) ON DELETE CASCADE,
    title      TEXT NOT NULL,
    source_url TEXT,
    content    TEXT NOT NULL,
    embedding  vector(1536),
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS fun_facts (
    id         SERIAL PRIMARY KEY,
    region_id  INTEGER REFERENCES regions(id) ON DELETE SET NULL,
    fact       TEXT NOT NULL,
    source_url TEXT
);

CREATE TABLE IF NOT EXISTS ai_cache (
    cache_key  TEXT PRIMARY KEY,
    payload    JSONB NOT NULL,
    expires_at TIMESTAMPTZ NOT NULL
);

CREATE TABLE IF NOT EXISTS visitors (
    id         UUID PRIMARY KEY,
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    last_seen  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS stamps (
    visitor_id UUID NOT NULL REFERENCES visitors(id) ON DELETE CASCADE,
    region_id  INTEGER NOT NULL REFERENCES regions(id) ON DELETE CASCADE,
    score      INTEGER NOT NULL,
    earned_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    PRIMARY KEY (visitor_id, region_id)
);

CREATE TABLE IF NOT EXISTS quiz_sessions (
    id          UUID PRIMARY KEY,
    visitor_id  UUID NOT NULL REFERENCES visitors(id) ON DELETE CASCADE,
    region_id   INTEGER REFERENCES regions(id) ON DELETE SET NULL,
    questions   JSONB NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    completed   BOOLEAN NOT NULL DEFAULT FALSE
);

CREATE TABLE IF NOT EXISTS saved_routes (
    id          UUID PRIMARY KEY,
    visitor_id  UUID REFERENCES visitors(id) ON DELETE SET NULL,
    title       TEXT NOT NULL,
    preferences JSONB NOT NULL,
    stops       JSONB NOT NULL,
    created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
