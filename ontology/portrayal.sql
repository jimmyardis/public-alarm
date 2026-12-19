-- A frame fixes geography, dates, media sample and mortality source.
CREATE TABLE portrayal_frame (
    id TEXT PRIMARY KEY NOT NULL,
    episode_id TEXT NOT NULL REFERENCES episode(id),
    source_id TEXT NOT NULL REFERENCES source(id),
    locator TEXT NOT NULL,
    geography TEXT NOT NULL,
    panel TEXT NOT NULL,
    broadcasts INTEGER NOT NULL CHECK(broadcasts>0),
    weekdays INTEGER NOT NULL CHECK(weekdays>0),
    mortality TEXT NOT NULL,
    deduplication TEXT NOT NULL,
    exclusions TEXT NOT NULL
);
CREATE TABLE portrayal_month (
    frame_id TEXT NOT NULL REFERENCES portrayal_frame(id),
    month TEXT NOT NULL CHECK(length(month)=7 AND date(month||'-01') IS month||'-01'),
    PRIMARY KEY(frame_id,month)
);
CREATE TABLE portrayal_cause (
    frame_id TEXT NOT NULL REFERENCES portrayal_frame(id),
    code TEXT NOT NULL,
    cause TEXT NOT NULL,
    accidental INTEGER NOT NULL CHECK(accidental IN (0,1)),
    deaths INTEGER NOT NULL CHECK(typeof(deaths)='integer' AND deaths>0),
    shown_pct REAL NOT NULL CHECK(shown_pct BETWEEN 0 AND 100 AND round(shown_pct,1)=shown_pct),
    PRIMARY KEY(frame_id,code),
    UNIQUE(frame_id,cause)
);
-- Integer arithmetic with half-up rounding to the reported tenth of a point.
-- For n deaths and t tenths of percent, (2t-1)n <= 2000k < (2t+1)n.
CREATE VIEW portrayal_bounds AS
WITH tenths AS (
    SELECT *,CAST(round(shown_pct*10) AS INTEGER) AS t FROM portrayal_cause
)
SELECT frame_id,code,cause,accidental,deaths,shown_pct,
    max(0,((2*t-1)*deaths+1999)/2000) AS compatible_min,
    min(deaths,((2*t+1)*deaths-1)/2000) AS compatible_max
FROM tenths;
CREATE VIEW portrayal_pairs AS
SELECT a.frame_id,a.code AS focal,b.code AS comparator,
       round(a.shown_pct-b.shown_pct,1) AS gap_pp,
       a.shown_pct/nullif(b.shown_pct,0) AS proportion_ratio
FROM portrayal_cause a JOIN portrayal_cause b ON a.frame_id=b.frame_id AND a.code<>b.code;
CREATE VIEW portrayal_violations AS
SELECT frame_id,code FROM portrayal_bounds WHERE compatible_min>compatible_max
UNION ALL
SELECT id,NULL FROM portrayal_frame f WHERE NOT EXISTS
    (SELECT 1 FROM portrayal_month m WHERE m.frame_id=f.id)
    OR (SELECT count(*) FROM portrayal_cause c WHERE c.frame_id=f.id)<2;
