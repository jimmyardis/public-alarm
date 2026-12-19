-- A contemporary report may establish carriage without identifying an episode.
CREATE TABLE program_carriage (
    id TEXT PRIMARY KEY NOT NULL,
    outlet_id TEXT NOT NULL REFERENCES media_entity(id),
    program_id TEXT NOT NULL REFERENCES program(id),
    source_id TEXT NOT NULL REFERENCES census_source(id),
    period TEXT NOT NULL CHECK(period GLOB '[0-9][0-9][0-9][0-9]-[0-9][0-9]'
        AND date(period || '-01') IS NOT NULL),
    local_start TEXT NOT NULL CHECK(time(local_start) IS NOT NULL AND length(local_start)=5
        AND local_start<'24:00'),
    local_end TEXT NOT NULL CHECK(time(local_end) IS NOT NULL AND length(local_end)=5
        AND local_end<='24:00' AND local_end>local_start),
    locator TEXT NOT NULL,
    UNIQUE(outlet_id,program_id,source_id,period,local_start)
);
CREATE VIEW reported_slots AS
SELECT pc.*, e.label AS station, p.name AS program_name, s.url, s.title AS publication
FROM program_carriage pc
JOIN media_entity e ON e.id=pc.outlet_id
JOIN program p ON p.id=pc.program_id
JOIN census_source s ON s.id=pc.source_id;

CREATE TABLE program_distribution (
    program_id TEXT NOT NULL REFERENCES program(id),
    distributor_id TEXT NOT NULL REFERENCES media_entity(id),
    reference_year INTEGER NOT NULL,
    source_id TEXT NOT NULL REFERENCES census_source(id),
    source_title TEXT NOT NULL,
    PRIMARY KEY(program_id,distributor_id,reference_year,source_id)
);
CREATE VIEW syndication_sources AS
SELECT d.*,e.label AS distributor,s.url,s.title AS publication,s.locator,s.published
FROM program_distribution d JOIN media_entity e ON e.id=d.distributor_id
JOIN census_source s ON s.id=d.source_id;

-- Keep distribution sources separate so duplicate references never multiply slots.
CREATE VIEW guide_observations AS
SELECT t.panel,t.issue_date,g.publication,g.market,g.url,g.locator,l.grid_id,l.program_id,
       p.name AS program_name,l.channel_label,l.daypart,l.local_start
FROM guide_target t JOIN schedule_grid g ON g.id=t.grid_id
JOIN guide_slot l ON l.grid_id=g.id JOIN program p ON p.id=l.program_id
WHERE t.reviewed=1;
CREATE VIEW guide_violations AS
SELECT t.panel AS id,'guide issue date mismatch' AS problem
FROM guide_target t JOIN schedule_grid g ON t.grid_id=g.id WHERE t.issue_date<>g.issue_date
UNION ALL
SELECT l.grid_id,'missing slot time' FROM schedule_listing l JOIN guide_target t USING(grid_id)
LEFT JOIN guide_slot s USING(grid_id,program_id,channel_label,daypart)
WHERE t.reviewed=1 AND s.local_start IS NULL
UNION ALL
SELECT d.program_id,'invalid distributor' FROM program_distribution d
JOIN media_entity e ON d.distributor_id=e.id WHERE e.kind<>'syndicator';
