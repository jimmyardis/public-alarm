PRAGMA foreign_keys=ON;
CREATE TABLE IF NOT EXISTS program(id TEXT PRIMARY KEY,name TEXT NOT NULL,medium TEXT NOT NULL);
CREATE TABLE IF NOT EXISTS broadcast(id TEXT PRIMARY KEY,program_id TEXT NOT NULL REFERENCES program(id),air_date TEXT,date_precision TEXT NOT NULL CHECK(date_precision IN ('day','month','year','unknown')),title TEXT, status TEXT NOT NULL CHECK(status IN ('lead','scheduled','broadcast_confirmed')), duration_seconds INTEGER CHECK(duration_seconds>0));
CREATE TABLE IF NOT EXISTS broadcast_source(id TEXT PRIMARY KEY,broadcast_id TEXT NOT NULL REFERENCES broadcast(id),url TEXT NOT NULL,source_type TEXT NOT NULL,locator TEXT,retrieved_at TEXT,rights TEXT);
CREATE TABLE IF NOT EXISTS segment(id TEXT PRIMARY KEY,broadcast_id TEXT NOT NULL REFERENCES broadcast(id),topic TEXT NOT NULL,start_seconds INTEGER,end_seconds INTEGER,CHECK(end_seconds>=start_seconds));
CREATE TABLE IF NOT EXISTS broadcast_claim(id TEXT PRIMARY KEY,segment_id TEXT NOT NULL REFERENCES segment(id),speaker_role TEXT,claim_text TEXT NOT NULL,source_id TEXT NOT NULL REFERENCES broadcast_source(id),locator TEXT,verification_status TEXT NOT NULL DEFAULT 'unreviewed');
CREATE TABLE IF NOT EXISTS sampling_frame(program_id TEXT REFERENCES program(id),period TEXT,expected_episodes INTEGER,located_episodes INTEGER,reviewed_episodes INTEGER,PRIMARY KEY(program_id,period),CHECK(reviewed_episodes<=located_episodes),CHECK(located_episodes<=expected_episodes));

CREATE TABLE broadcast_claim_context (
    claim_id TEXT REFERENCES broadcast_claim(id) NOT NULL,
    source_id TEXT REFERENCES source(id) NOT NULL,
    locator TEXT NOT NULL,
    assessment TEXT NOT NULL,
    PRIMARY KEY(claim_id, source_id)
);
