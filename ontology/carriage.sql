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
