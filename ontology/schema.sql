PRAGMA foreign_keys=ON;
CREATE TABLE episode(id TEXT PRIMARY KEY,title TEXT NOT NULL,start_year INTEGER,end_year INTEGER,topic TEXT,status TEXT,date_precision TEXT,evidence_status TEXT,CHECK(end_year>=start_year));
CREATE TABLE source(id TEXT PRIMARY KEY,url TEXT NOT NULL,publisher TEXT,published_at TEXT,retrieved_at TEXT,archive_url TEXT,content_hash TEXT);
CREATE TABLE claim(id TEXT PRIMARY KEY,episode_id TEXT REFERENCES episode(id),source_id TEXT REFERENCES source(id),claim_text TEXT NOT NULL,asserted_at TEXT,claim_type TEXT);
CREATE TABLE evidence(id TEXT PRIMARY KEY,claim_id TEXT REFERENCES claim(id),source_id TEXT REFERENCES source(id),relationship TEXT CHECK(relationship IN ('supports','contradicts','qualifies','inconclusive')),available_at TEXT,review_note TEXT);
CREATE TABLE provenance(id TEXT PRIMARY KEY,from_source TEXT REFERENCES source(id),to_source TEXT REFERENCES source(id),relationship TEXT,review_note TEXT);
CREATE TABLE attention(id TEXT PRIMARY KEY,episode_id TEXT REFERENCES episode(id),period_start TEXT,period_end TEXT,channel TEXT,panel_id TEXT,numerator REAL,denominator REAL,unit TEXT,source_id TEXT REFERENCES source(id));
CREATE TABLE outcome(id TEXT PRIMARY KEY,episode_id TEXT REFERENCES episode(id),observed_at TEXT,metric TEXT,value REAL,unit TEXT,source_id TEXT REFERENCES source(id),note TEXT);
