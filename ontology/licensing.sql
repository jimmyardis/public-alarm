-- A review checks a frozen roster against a second, independently keyed source.
CREATE TABLE license_review (
    frame_id TEXT NOT NULL,
    entry_key TEXT NOT NULL,
    observed_call TEXT NOT NULL,
    observed_band TEXT NOT NULL CHECK(observed_band IN ('AM','FM')),
    observed_khz INTEGER NOT NULL CHECK(observed_khz>0),
    license_link TEXT NOT NULL REFERENCES media_link(id),
    group_link TEXT REFERENCES media_link(id),
    guide_source TEXT NOT NULL REFERENCES census_source(id),
    contrary_source TEXT REFERENCES census_source(id),
    PRIMARY KEY(frame_id,entry_key),
    FOREIGN KEY(frame_id,entry_key) REFERENCES census_member(frame_id,entry_key)
);
CREATE VIEW license_audit AS
SELECT m.frame_id,m.entry_key,m.entity_id,r.observed_call,r.observed_band,r.observed_khz,
       l.object_id AS licensee,l.status AS license_status,g.object_id AS group_owner,
       l.source_id,g.source_id AS group_source,r.guide_source,r.contrary_source,l.note,
       CASE WHEN r.entry_key IS NULL THEN 'unchecked'
            WHEN l.status='documented' THEN 'listed'
            ELSE l.status END AS finding
FROM census_member m LEFT JOIN license_review r USING(frame_id,entry_key)
LEFT JOIN media_link l ON l.id=r.license_link LEFT JOIN media_link g ON g.id=r.group_link
WHERE m.frame_id IN (SELECT frame_id FROM license_review);
-- Only traverse documented paths while the observation years still overlap.
CREATE VIEW ownership_cycles AS
WITH RECURSIVE edges AS (
    SELECT subject_id,object_id,first_year,last_year FROM media_link
    WHERE relation='owned_by' AND status='documented'
), paths(start,current,lo,hi) AS (
    SELECT * FROM edges
    UNION
    SELECT p.start,e.object_id,max(p.lo,e.first_year),min(p.hi,e.last_year)
    FROM paths p JOIN edges e ON e.subject_id=p.current
    WHERE e.first_year<=p.hi AND e.last_year>=p.lo
)
SELECT start,lo,hi FROM paths WHERE start=current;
CREATE VIEW license_violations AS
SELECT start AS id,'ownership cycle' AS problem FROM ownership_cycles
UNION ALL
SELECT r.entry_key AS id,'invalid license review' AS problem FROM license_review r
JOIN census_member m USING(frame_id,entry_key)
JOIN census_frame f ON f.id=m.frame_id
JOIN media_link l ON l.id=r.license_link
LEFT JOIN media_link g ON g.id=r.group_link
LEFT JOIN radio_evidence e ON e.frame_id=r.frame_id AND e.entry_key=r.entry_key
WHERE m.entity_id IS NOT l.subject_id OR l.relation<>'license_held_by'
   OR e.band IS NOT r.observed_band OR e.frequency_khz IS NOT r.observed_khz OR m.entry_key<>r.observed_call
   OR f.medium<>'radio' OR CAST(substr(f.snapshot,1,4) AS INTEGER) NOT BETWEEN l.first_year AND l.last_year
   OR (r.contrary_source IS NOT NULL AND l.status='documented')
   OR (r.group_link IS NOT NULL AND (g.subject_id<>m.entity_id OR g.relation<>'owned_by'
       OR g.status<>'documented' OR CAST(substr(f.snapshot,1,4) AS INTEGER) NOT BETWEEN g.first_year AND g.last_year));
