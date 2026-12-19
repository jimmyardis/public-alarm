-- Standalone census v1. All dates are historical observations, never carry-forward.
PRAGMA foreign_keys = ON;
CREATE TABLE census_source (
    id TEXT PRIMARY KEY NOT NULL,
    title TEXT NOT NULL,
    url TEXT NOT NULL CHECK(url LIKE 'https://%'),
    published TEXT,
    retrieved TEXT NOT NULL CHECK(date(retrieved) IS retrieved),
    locator TEXT NOT NULL CHECK(length(trim(locator)) > 0),
    source_type TEXT NOT NULL CHECK(source_type IN ('catalog','regulator','trade','retrospective','inventory','listing')),
    rights TEXT NOT NULL DEFAULT 'Metadata and links only'
);
CREATE TABLE census_place (
    id TEXT PRIMARY KEY NOT NULL,
    name TEXT NOT NULL,
    scale TEXT NOT NULL CHECK(scale IN ('international','national','region','state','metro','county','local')),
    parent_id TEXT REFERENCES census_place(id),
    CHECK(id <> parent_id)
);
CREATE TABLE media_entity (
    id TEXT PRIMARY KEY NOT NULL,
    label TEXT NOT NULL,
    kind TEXT NOT NULL CHECK(kind IN ('outlet','organization','network','syndicator','wire','facility','service')),
    medium TEXT CHECK(medium IN ('newspaper','magazine','television','radio','digital','wire','podcast','other')),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    CHECK(kind <> 'outlet' OR medium IS NOT NULL)
);
-- A public identity can change without the underlying outlet changing.
CREATE TABLE media_identity (
    id TEXT PRIMARY KEY NOT NULL,
    entity_id TEXT NOT NULL REFERENCES media_entity(id),
    scheme TEXT NOT NULL,
    identifier TEXT NOT NULL,
    first_year INTEGER NOT NULL,
    last_year INTEGER NOT NULL CHECK(last_year >= first_year),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    UNIQUE(entity_id, scheme, identifier, first_year, source_id)
);
CREATE TABLE media_link (
    id TEXT PRIMARY KEY NOT NULL,
    subject_id TEXT NOT NULL REFERENCES media_entity(id),
    relation TEXT NOT NULL CHECK(relation IN
        ('affiliated_with','owned_by','license_held_by','operated_by','supplied_by','distributed_by',
         'merged_into','succeeded_by','uses_facility','simulcasts','reprints_from')),
    object_id TEXT NOT NULL REFERENCES media_entity(id),
    first_year INTEGER NOT NULL,
    last_year INTEGER NOT NULL CHECK(last_year >= first_year),
    status TEXT NOT NULL CHECK(status IN ('documented','announced','provisional','disputed')),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    note TEXT NOT NULL,
    CHECK(subject_id <> object_id),
    UNIQUE(subject_id, relation, object_id, first_year, source_id)
);
CREATE TABLE media_presence (
    outlet_id TEXT NOT NULL REFERENCES media_entity(id),
    place_id TEXT NOT NULL REFERENCES census_place(id),
    role TEXT NOT NULL CHECK(role IN ('listed_in','listed_in_market','published_in','licensed_to','serves','carried_in','headquartered_in')),
    first_year INTEGER NOT NULL,
    last_year INTEGER NOT NULL CHECK(last_year >= first_year),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    status TEXT NOT NULL CHECK(status IN ('documented','provisional','disputed')),
    PRIMARY KEY(outlet_id, place_id, role, first_year, source_id)
);

-- Denominators belong to a dated, scoped list and a specific counting unit.
CREATE TABLE census_frame (
    id TEXT PRIMARY KEY NOT NULL,
    label TEXT NOT NULL,
    place_id TEXT NOT NULL REFERENCES census_place(id),
    snapshot TEXT NOT NULL CHECK(
        snapshot GLOB '[0-9][0-9][0-9][0-9]' OR date(snapshot) IS snapshot
    ),
    medium TEXT NOT NULL,
    unit TEXT NOT NULL CHECK(unit IN ('license','outlet','channel_label','issue_page','title','service')),
    design TEXT NOT NULL CHECK(design IN ('aggregate','roster','purposive','open')),
    expected INTEGER CHECK(expected >= 0),
    scope TEXT NOT NULL,
    source_id TEXT NOT NULL REFERENCES census_source(id),
    CHECK((design='open') = (expected IS NULL))
);
CREATE TABLE census_member (
    frame_id TEXT NOT NULL REFERENCES census_frame(id),
    entry_key TEXT NOT NULL,
    entity_id TEXT REFERENCES media_entity(id),
    resolution TEXT NOT NULL CHECK(resolution IN ('matched','unresolved','disputed')),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    PRIMARY KEY(frame_id, entry_key),
    CHECK((resolution='matched') = (entity_id IS NOT NULL))
);
-- Separate evidence for each stage. A reviewed fragment does not imply full coverage.
CREATE TABLE census_audit (
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    stage TEXT NOT NULL CHECK(stage IN ('survival','access','acquisition','review')),
    finding TEXT NOT NULL CHECK(finding IN ('yes','no','partial','unknown')),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    note TEXT NOT NULL CHECK(length(trim(note)) > 0),
    PRIMARY KEY(frame_id,entry_key,stage),
    FOREIGN KEY(frame_id,entry_key) REFERENCES census_member(frame_id,entry_key)
);
CREATE VIEW census_coverage AS
WITH summary AS (
    SELECT frame_id, count(*) AS listed,
           sum(resolution='matched') AS matched,
           count(DISTINCT entity_id) AS distinct_entities
    FROM census_member GROUP BY frame_id
)
SELECT f.*, coalesce(s.listed,0) AS listed, coalesce(s.matched,0) AS matched,
       coalesce(s.distinct_entities,0) AS distinct_entities,
       CASE WHEN f.design IN ('roster','purposive') AND f.expected > 0
            THEN 1.0 * coalesce(s.matched,0) / f.expected END AS resolution_share
FROM census_frame f LEFT JOIN summary s ON f.id=s.frame_id;
CREATE VIEW census_stages AS
WITH stages(stage) AS (VALUES ('survival'),('access'),('acquisition'),('review'))
SELECT f.id AS frame_id, stages.stage,
       sum(CASE WHEN a.finding='yes' THEN 1 ELSE 0 END) AS complete,
       sum(CASE WHEN a.finding='partial' THEN 1 ELSE 0 END) AS partial,
       sum(CASE WHEN a.finding='no' THEN 1 ELSE 0 END) AS negative,
       f.expected-count(CASE WHEN a.finding IN ('yes','partial','no') THEN 1 END) AS unknown
FROM census_frame f CROSS JOIN stages
LEFT JOIN census_audit a ON a.frame_id=f.id AND a.stage=stages.stage
WHERE f.design IN ('roster','purposive')
GROUP BY f.id, stages.stage;

CREATE VIEW place_ancestors AS
WITH RECURSIVE lineage(place_id, ancestor) AS (
    SELECT id,id FROM census_place
    UNION
    SELECT l.place_id,p.parent_id FROM lineage l JOIN census_place p ON p.id=l.ancestor
    WHERE p.parent_id IS NOT NULL
) SELECT * FROM lineage;

CREATE VIEW census_violations AS
SELECT id AS record_id,'invalid roster size' AS problem FROM census_coverage
WHERE listed > expected OR (design='aggregate' AND listed<>0)
UNION ALL
SELECT m.frame_id,'duplicate outlet' FROM census_member m JOIN census_frame f ON f.id=m.frame_id
WHERE f.unit='outlet' AND m.entity_id IS NOT NULL
GROUP BY m.frame_id,m.entity_id HAVING count(*)>1
UNION ALL
SELECT m.frame_id,'incompatible identity' FROM census_member m
JOIN census_frame f ON f.id=m.frame_id JOIN media_entity e ON e.id=m.entity_id
WHERE e.medium IS NOT f.medium OR (f.unit IN ('title','outlet','channel_label') AND e.kind<>'outlet')
UNION ALL
SELECT p.outlet_id,'place attached to non-outlet' FROM media_presence p
JOIN media_entity e ON p.outlet_id=e.id WHERE e.kind<>'outlet'
UNION ALL
SELECT l.id,'invalid license holder' FROM media_link l
JOIN media_entity a ON a.id=l.subject_id JOIN media_entity b ON b.id=l.object_id
WHERE l.relation='license_held_by' AND (a.kind<>'outlet' OR b.kind<>'organization')
UNION ALL
SELECT l.id,'invalid owner' FROM media_link l JOIN media_entity b ON b.id=l.object_id
WHERE l.relation='owned_by' AND b.kind NOT IN ('organization','network')
UNION ALL
SELECT l.id,'affiliation requires outlet and network' FROM media_link l
JOIN media_entity a ON a.id=l.subject_id JOIN media_entity b ON b.id=l.object_id
WHERE l.relation='affiliated_with' AND (a.kind<>'outlet' OR b.kind<>'network')
UNION ALL
SELECT m.frame_id,'no dated identity in this place' FROM census_member m
JOIN census_frame f ON f.id=m.frame_id
WHERE m.resolution='matched' AND f.unit IN ('title','outlet') AND NOT EXISTS (
    SELECT 1 FROM media_presence p WHERE p.outlet_id=m.entity_id
    AND p.place_id IN (SELECT place_id FROM place_ancestors WHERE ancestor=f.place_id)
    AND p.status='documented'
    AND CAST(substr(f.snapshot,1,4) AS INTEGER) BETWEEN p.first_year AND p.last_year
);

-- Store what each directory actually printed before matching to an outlet.
CREATE TABLE station_listing (
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    channel INTEGER NOT NULL CHECK(channel BETWEEN 1 AND 99),
    description TEXT,
    PRIMARY KEY(frame_id, entry_key),
    FOREIGN KEY(frame_id, entry_key) REFERENCES census_member(frame_id, entry_key)
);
CREATE TABLE roster_comparison (
    id TEXT PRIMARY KEY NOT NULL,
    primary_frame TEXT NOT NULL REFERENCES census_frame(id),
    comparison_frame TEXT NOT NULL REFERENCES census_frame(id),
    interpretation TEXT NOT NULL,
    CHECK(primary_frame <> comparison_frame)
);
-- Multiple names can share a printed contact. Keep page order independent of identity.
CREATE TABLE directory_section (
    source_id TEXT PRIMARY KEY NOT NULL REFERENCES census_source(id),
    heading TEXT NOT NULL,
    row_count INTEGER NOT NULL CHECK(row_count>0)
);
CREATE TABLE directory_item (
    source_id TEXT NOT NULL REFERENCES directory_section(source_id),
    row_no INTEGER NOT NULL CHECK(row_no>0),
    position INTEGER NOT NULL CHECK(position>0),
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    descriptor TEXT,
    frequency_khz INTEGER CHECK(frequency_khz>0),
    PRIMARY KEY(source_id,row_no,position),
    UNIQUE(frame_id,entry_key),
    FOREIGN KEY(frame_id,entry_key) REFERENCES census_member(frame_id,entry_key)
);
CREATE TABLE outlet_event (
    outlet_id TEXT NOT NULL REFERENCES media_entity(id),
    event_date TEXT NOT NULL CHECK(date(event_date) IS event_date),
    event TEXT NOT NULL CHECK(event IN ('ceased publication','first issue','last issue','launched')),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    PRIMARY KEY(outlet_id,event_date,event,source_id)
);
CREATE TABLE directory_dispute (
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    candidate_id TEXT NOT NULL REFERENCES media_entity(id),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    reason TEXT NOT NULL CHECK(length(trim(reason))>0),
    PRIMARY KEY(frame_id,entry_key,candidate_id),
    FOREIGN KEY(frame_id,entry_key) REFERENCES directory_item(frame_id,entry_key)
);
CREATE VIEW directory_violations AS
SELECT m.frame_id AS id,'dispute status mismatch' AS problem FROM directory_item i
JOIN census_member m USING(frame_id,entry_key)
WHERE (m.resolution='disputed')<>EXISTS(
    SELECT 1 FROM directory_dispute d WHERE d.frame_id=m.frame_id AND d.entry_key=m.entry_key)
UNION ALL
SELECT m.frame_id,'matched after closure' FROM census_member m
JOIN census_frame f ON f.id=m.frame_id JOIN outlet_event e ON e.outlet_id=m.entity_id
WHERE e.event='ceased publication' AND e.event_date<f.snapshot
UNION ALL
SELECT s.source_id AS id,'incomplete directory' AS problem FROM directory_section s
LEFT JOIN directory_item i USING(source_id)
GROUP BY s.source_id HAVING count(DISTINCT row_no)<>s.row_count OR max(row_no)>s.row_count
UNION ALL
SELECT source_id,'missing name in row' FROM directory_item GROUP BY source_id,row_no
HAVING max(position)<>count(*)
UNION ALL
SELECT m.frame_id,'inconsistent directory item' FROM census_member m
JOIN census_frame f ON f.id=m.frame_id JOIN directory_section s ON s.source_id=f.source_id
LEFT JOIN directory_item i USING(frame_id,entry_key)
LEFT JOIN media_entity e ON e.id=m.entity_id
WHERE i.source_id IS NOT f.source_id OR m.source_id<>f.source_id
   OR (f.medium='radio')<>(i.frequency_khz IS NOT NULL)
   OR (f.medium='wire' AND m.resolution='matched' AND e.kind<>'wire')
UNION ALL
SELECT f.id,'missing directory member' FROM census_coverage f JOIN directory_section s USING(source_id)
WHERE f.expected IS NOT f.listed
UNION ALL
SELECT i.frame_id,'wrong directory source' FROM directory_item i
JOIN census_frame f ON f.id=i.frame_id WHERE i.source_id<>f.source_id;

CREATE VIEW station_observation AS
SELECT frame_id,entry_key,channel,description,NULL AS frequency_khz,
       CASE WHEN entry_key LIKE '%-TV' THEN substr(entry_key,1,length(entry_key)-3)
            ELSE entry_key END AS callsign
FROM station_listing
UNION ALL
SELECT frame_id,entry_key,NULL,descriptor,frequency_khz,entry_key
FROM directory_item WHERE frequency_khz IS NOT NULL;

CREATE VIEW station_crosswalk AS
WITH entries AS (
    SELECT l.*, m.entity_id, m.resolution
    FROM station_observation l JOIN census_member m USING(frame_id,entry_key)
), pairs AS (
    SELECT c.id, a.entry_key AS primary_entry, a.channel AS primary_channel,
           b.entry_key AS comparison_entry, b.channel AS comparison_channel,
           a.entity_id AS primary_id, b.entity_id AS comparison_id,
           a.description AS primary_description, b.description AS comparison_description,
           a.frequency_khz AS primary_khz, b.frequency_khz AS comparison_khz
    FROM roster_comparison c JOIN entries a ON a.frame_id=c.primary_frame
    LEFT JOIN entries b ON b.frame_id=c.comparison_frame AND b.callsign=a.callsign
    UNION ALL
    SELECT c.id, NULL, NULL, b.entry_key, b.channel, NULL, b.entity_id, NULL, b.description, NULL, b.frequency_khz
    FROM roster_comparison c JOIN entries b ON b.frame_id=c.comparison_frame
    WHERE NOT EXISTS (SELECT 1 FROM entries a
                      WHERE a.frame_id=c.primary_frame AND a.callsign=b.callsign)
)
SELECT *, CASE WHEN primary_entry IS NULL THEN 'comparison only'
               WHEN comparison_entry IS NULL THEN 'primary only'
               WHEN primary_channel<>comparison_channel THEN 'channel conflict'
               WHEN primary_khz<>comparison_khz THEN 'frequency conflict'
               WHEN primary_id IS NULL OR comparison_id IS NULL THEN 'unresolved'
               WHEN primary_id<>comparison_id THEN 'identity conflict'
               ELSE 'agreement' END AS result
FROM pairs;
