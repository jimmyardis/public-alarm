CREATE TABLE nh_weekday (
    year INTEGER NOT NULL CHECK(year BETWEEN 1985 AND 1999),
    quarter INTEGER NOT NULL CHECK(quarter BETWEEN 1 AND 4),
    weekday INTEGER NOT NULL CHECK(weekday BETWEEN 0 AND 4),
    eligible_dates INTEGER NOT NULL CHECK(eligible_dates BETWEEN 12 AND 14),
    target_date TEXT NOT NULL UNIQUE CHECK(date(target_date) IS target_date),
    PRIMARY KEY(year,quarter,weekday),
    CHECK(CAST(strftime('%Y',target_date) AS INTEGER)=year),
    CHECK((CAST(strftime('%m',target_date) AS INTEGER)-1)/3+1=quarter),
    CHECK(CAST(strftime('%w',target_date) AS INTEGER)=weekday+1)
);
CREATE TABLE nh_mods_page (
    page INTEGER PRIMARY KEY CHECK(page>=0),
    url TEXT NOT NULL UNIQUE,
    retrieved TEXT NOT NULL,
    sha256 TEXT NOT NULL CHECK(length(sha256)=64 AND sha256 NOT GLOB '*[^a-f0-9]*'),
    size INTEGER NOT NULL CHECK(size>0),
    next_token TEXT
);
CREATE TABLE nh_mods_record (
    archive_id TEXT PRIMARY KEY NOT NULL,
    created TEXT NOT NULL CHECK(date(created) IS created),
    title TEXT NOT NULL,
    series TEXT NOT NULL CHECK(series IN ('The MacNeil/Lehrer NewsHour','The NewsHour with Jim Lehrer')),
    page INTEGER NOT NULL REFERENCES nh_mods_page(page)
);
-- Link only by ID. Separate creation-date candidates can share the same date.
CREATE VIEW nh_reconciliation AS
WITH air AS (
    SELECT DISTINCT replace(substr(s.url,length('https://americanarchive.org/catalog/')+1),
        'cpb-aacip-','cpb-aacip/') AS archive_id,b.id,b.air_date
    FROM broadcast b JOIN broadcast_source s ON s.broadcast_id=b.id
    WHERE b.program_id='newshour' AND b.status='broadcast_confirmed'
      AND s.url LIKE 'https://americanarchive.org/catalog/cpb-aacip-%'
)
SELECT m.*,a.id AS broadcast_id,a.air_date,r.decision,
       'https://americanarchive.org/catalog/'||replace(m.archive_id,'/','-') AS url,
       count(*) OVER (PARTITION BY m.created) AS same_date,
       CASE WHEN a.id IS NOT NULL AND a.air_date=m.created THEN 'same ID and date'
            WHEN a.id IS NOT NULL THEN 'dates differ'
            WHEN r.archive_id IS NOT NULL THEN 'index hold'
            ELSE 'creation date only' END AS finding
FROM nh_mods_record m LEFT JOIN air a USING(archive_id) LEFT JOIN nh_record r USING(archive_id);

CREATE VIEW nh_target_evidence AS
WITH dates AS (
    SELECT 'quarterly' AS panel, target_date FROM nh_weekday
    UNION ALL SELECT panel_id,target_date FROM sample_target WHERE program_id='newshour'
    UNION ALL SELECT 'weekdays-1988',d FROM (
        WITH RECURSIVE calendar(d) AS (
          SELECT '1988-01-01' UNION ALL SELECT date(d,'+1 day') FROM calendar WHERE d<'1988-12-31'
        ) SELECT d FROM calendar WHERE strftime('%w',d) BETWEEN '1' AND '5'
    )
), dated AS (
    SELECT b.air_date,count(DISTINCT b.id) AS confirmed,
           max(EXISTS(SELECT 1 FROM sample_target s WHERE s.broadcast_id=b.id
                     AND s.review_scope IN ('excerpt','full'))) AS any_review
    FROM broadcast b WHERE program_id='newshour' AND status='broadcast_confirmed'
    GROUP BY b.air_date
), metadata AS (
    SELECT created,count(*) AS candidates FROM nh_mods_record GROUP BY created
), holds AS (
    SELECT catalog_date,count(*) AS held FROM nh_record WHERE decision<>'matched' GROUP BY catalog_date
)
SELECT d.panel,d.target_date,coalesce(a.confirmed,0) AS confirmed,
       coalesce(a.any_review,0) AS any_review,coalesce(m.candidates,0) AS candidates,
       coalesce(h.held,0) AS held
FROM dates d LEFT JOIN dated a ON a.air_date=d.target_date
LEFT JOIN metadata m ON m.created=d.target_date LEFT JOIN holds h ON h.catalog_date=d.target_date;

CREATE VIEW nh_target_counts AS
SELECT panel,substr(target_date,1,4) AS year,count(*) AS targets,
       sum(confirmed>0) AS located,sum(any_review) AS reviewed,
       sum(candidates>0) AS creation_dates,sum(held>0) AS held_dates,
       sum(confirmed=0 AND candidates=0 AND held=0) AS no_record
FROM nh_target_evidence GROUP BY panel,substr(target_date,1,4);
