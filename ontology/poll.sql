CREATE TABLE poll_wave(
    id TEXT PRIMARY KEY NOT NULL,
    field_start TEXT NOT NULL CHECK(date(field_start) IS field_start),
    field_end TEXT NOT NULL CHECK(date(field_end) IS field_end AND field_end>=field_start),
    population TEXT NOT NULL,
    mode TEXT NOT NULL,
    sample_size INTEGER CHECK(sample_size IS NULL OR sample_size>0 AND typeof(sample_size)='integer'),
    method_source TEXT NOT NULL REFERENCES source(id),
    method_locator TEXT NOT NULL
);
CREATE TABLE poll_item(
    id TEXT PRIMARY KEY NOT NULL,
    episode_id TEXT NOT NULL REFERENCES episode(id),
    concept TEXT NOT NULL,
    response TEXT NOT NULL,
    scope TEXT NOT NULL,
    UNIQUE(episode_id,concept,response,scope)
);
CREATE TABLE poll_result(
    wave_id TEXT NOT NULL REFERENCES poll_wave(id),
    item_id TEXT NOT NULL REFERENCES poll_item(id),
    pct REAL NOT NULL CHECK(pct BETWEEN 0 AND 100),
    item_base INTEGER CHECK(item_base IS NULL OR item_base>0 AND typeof(item_base)='integer'),
    result_source TEXT NOT NULL REFERENCES source(id),
    locator TEXT NOT NULL,
    PRIMARY KEY(wave_id,item_id)
);
CREATE VIEW poll_series AS
SELECT i.*,w.id AS wave_id,w.field_start,w.field_end,w.population,w.mode,w.sample_size,
    r.item_base,r.pct,r.locator,s.url,s.published_at,w.method_locator,m.url AS method_url
FROM poll_result r JOIN poll_wave w ON r.wave_id=w.id JOIN poll_item i ON i.id=r.item_id
JOIN source s ON s.id=r.result_source JOIN source m ON m.id=w.method_source;
CREATE VIEW poll_violations AS
SELECT wave_id,id FROM poll_series
WHERE item_base>sample_size OR published_at<field_end OR length(field_end)<>10 OR length(field_start)<>10;

CREATE TABLE case_event(
    id TEXT PRIMARY KEY NOT NULL,
    episode_id TEXT NOT NULL REFERENCES episode(id),
    event_date TEXT NOT NULL CHECK(
        (length(event_date)=7 AND date(event_date||'-01') IS event_date||'-01') OR
        (length(event_date)=10 AND date(event_date) IS event_date)),
    incident_id TEXT,
    kind TEXT NOT NULL CHECK(kind IN ('readiness','response','disruption','recovery','assessment')),
    description TEXT NOT NULL,
    limitation TEXT NOT NULL,
    source_id TEXT NOT NULL REFERENCES source(id),
    locator TEXT NOT NULL
);
CREATE VIEW case_timeline AS
SELECT e.*,s.publisher,s.published_at,s.url FROM case_event e JOIN source s ON e.source_id=s.id;
