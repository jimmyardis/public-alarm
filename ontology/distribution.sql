-- Distribution lists describe advertised listening options, independently of carriage logs.
CREATE TABLE distribution_panel (
    id TEXT PRIMARY KEY NOT NULL,
    season INTEGER NOT NULL,
    service TEXT NOT NULL,
    region_id TEXT NOT NULL REFERENCES census_place(id),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    claimed_station_min INTEGER CHECK(claimed_station_min>0),
    claimed_market_min INTEGER CHECK(claimed_market_min>0)
);
CREATE TABLE distribution_page (
    panel TEXT NOT NULL REFERENCES distribution_panel(id),
    page INTEGER NOT NULL CHECK(page>0),
    expected_lines INTEGER NOT NULL CHECK(expected_lines>0),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    PRIMARY KEY(panel,page)
);
CREATE TABLE distribution_listing (
    panel TEXT NOT NULL,
    page INTEGER NOT NULL,
    line_no INTEGER NOT NULL CHECK(line_no>0),
    place_label TEXT NOT NULL CHECK(length(trim(place_label))>0),
    call_sign TEXT NOT NULL CHECK(length(trim(call_sign))>0),
    band TEXT NOT NULL CHECK(band IN ('AM','FM')),
    frequency_khz INTEGER NOT NULL CHECK(typeof(frequency_khz)='integer' AND frequency_khz>0),
    PRIMARY KEY(panel,page,line_no),
    UNIQUE(panel,place_label,call_sign,band,frequency_khz),
    FOREIGN KEY(panel,page) REFERENCES distribution_page(panel,page)
);
-- Targeted lookups do not invent row numbers or claim a complete directory.
CREATE TABLE radio_reference (
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    band TEXT NOT NULL CHECK(band IN ('AM','FM')),
    frequency_khz INTEGER NOT NULL CHECK(typeof(frequency_khz)='integer' AND frequency_khz>0),
    place_id TEXT NOT NULL REFERENCES census_place(id),
    PRIMARY KEY(frame_id,entry_key),
    FOREIGN KEY(frame_id,entry_key) REFERENCES census_member(frame_id,entry_key)
);
CREATE VIEW radio_evidence AS
SELECT frame_id,entry_key,band,frequency_khz FROM radio_reference
UNION ALL
SELECT frame_id,entry_key,'AM',frequency_khz FROM directory_item WHERE frequency_khz IS NOT NULL;

CREATE TABLE distribution_dispute (
    panel TEXT NOT NULL REFERENCES distribution_panel(id),
    call_sign TEXT NOT NULL,
    band TEXT NOT NULL CHECK(band IN ('AM','FM')),
    frequency_khz INTEGER NOT NULL,
    candidate_id TEXT REFERENCES media_entity(id),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    reason TEXT NOT NULL CHECK(length(trim(reason))>0),
    PRIMARY KEY(panel,call_sign,band,frequency_khz)
);
CREATE TABLE distribution_match (
    panel TEXT NOT NULL REFERENCES distribution_panel(id),
    call_sign TEXT NOT NULL,
    band TEXT NOT NULL CHECK(band IN ('AM','FM')),
    frequency_khz INTEGER NOT NULL,
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    rationale TEXT NOT NULL CHECK(length(trim(rationale))>0),
    PRIMARY KEY(panel,call_sign,band,frequency_khz),
    FOREIGN KEY(frame_id,entry_key) REFERENCES census_member(frame_id,entry_key)
);
CREATE VIEW distribution_signals AS
SELECT d.panel,d.call_sign,d.band,d.frequency_khz,count(*) AS places,
       m.entity_id,m.source_id AS identity_source,x.rationale
FROM distribution_listing d LEFT JOIN distribution_match x USING(panel,call_sign,band,frequency_khz)
LEFT JOIN census_member m ON m.frame_id=x.frame_id AND m.entry_key=x.entry_key
GROUP BY d.panel,d.call_sign,d.band,d.frequency_khz;
CREATE VIEW distribution_counts AS
WITH signals AS (
    SELECT panel,count(*) AS dial_labels,count(entity_id) AS matched_labels,
           count(DISTINCT entity_id) AS distinct_outlets FROM distribution_signals GROUP BY panel
)
SELECT d.panel,count(*) AS listings,count(DISTINCT place_label) AS places,
       count(DISTINCT call_sign) AS calls,s.dial_labels,s.matched_labels,s.distinct_outlets
FROM distribution_listing d JOIN signals s USING(panel) GROUP BY d.panel;
CREATE VIEW distribution_violations AS
SELECT r.frame_id AS id,'invalid radio reference' AS problem FROM radio_reference r
JOIN census_member m USING(frame_id,entry_key) JOIN census_frame f ON f.id=r.frame_id
WHERE f.medium<>'radio' OR m.resolution<>'matched'
   OR (r.band='FM' AND r.frequency_khz<10000)
   OR (r.band='AM' AND r.frequency_khz>=10000)
   OR EXISTS (SELECT 1 FROM directory_item i WHERE i.frame_id=r.frame_id AND i.entry_key=r.entry_key)
   OR NOT EXISTS (SELECT 1 FROM media_presence p
        WHERE p.outlet_id=m.entity_id AND p.place_id=r.place_id AND p.source_id=m.source_id
        AND p.status='documented' AND CAST(substr(f.snapshot,1,4) AS INTEGER) BETWEEN p.first_year AND p.last_year)
UNION ALL
SELECT x.panel,'invalid distribution dispute' FROM distribution_dispute x
LEFT JOIN distribution_signals s USING(panel,call_sign,band,frequency_khz)
WHERE s.panel IS NULL OR s.entity_id IS NOT NULL
UNION ALL
SELECT p.panel AS id,'incomplete distribution page' AS problem
FROM distribution_page p LEFT JOIN distribution_listing d USING(panel,page)
GROUP BY p.panel,p.page
HAVING count(d.line_no)<>p.expected_lines OR max(d.line_no)>p.expected_lines
UNION ALL
SELECT p.id,'missing distribution pages' FROM distribution_panel p
WHERE NOT EXISTS (SELECT 1 FROM distribution_page g WHERE g.panel=p.id)
UNION ALL
SELECT x.panel,'unsubstantiated distribution match' FROM distribution_match x
JOIN distribution_panel p ON p.id=x.panel
JOIN census_member m ON m.frame_id=x.frame_id AND m.entry_key=x.entry_key
JOIN census_frame f ON f.id=m.frame_id
LEFT JOIN radio_evidence i ON i.frame_id=m.frame_id AND i.entry_key=m.entry_key
WHERE m.resolution<>'matched' OR f.medium<>'radio' OR x.call_sign<>m.entry_key
   OR p.season<>CAST(substr(f.snapshot,1,4) AS INTEGER)
   OR x.band IS NOT i.band OR x.frequency_khz IS NOT i.frequency_khz
   OR NOT EXISTS (SELECT 1 FROM distribution_listing d WHERE d.panel=x.panel
        AND d.call_sign=x.call_sign AND d.band=x.band AND d.frequency_khz=x.frequency_khz);

-- Compare exact sets per printed place. A station reordering is not a change.
CREATE VIEW distribution_changes AS
WITH labels AS (
    SELECT DISTINCT place_label FROM distribution_listing WHERE panel IN ('net88','net89')
), common AS (
    SELECT a.place_label,count(*) AS n FROM distribution_listing a
    JOIN distribution_listing b USING(place_label,call_sign,band,frequency_khz)
    WHERE a.panel='net88' AND b.panel='net89' GROUP BY a.place_label
), tallies AS (
    SELECT l.place_label,sum(d.panel='net88') AS before_count,
           sum(d.panel='net89') AS after_count,coalesce(c.n,0) AS retained
    FROM labels l JOIN distribution_listing d USING(place_label)
    LEFT JOIN common c USING(place_label)
    GROUP BY l.place_label
)
SELECT *,CASE WHEN before_count=0 THEN '1989 only' WHEN after_count=0 THEN '1988 only'
              WHEN before_count=retained AND after_count=retained THEN 'same'
              ELSE 'changed' END AS finding
FROM tallies;
