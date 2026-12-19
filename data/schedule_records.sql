INSERT INTO schedule_grid VALUES (
    'island-reporter-19930702-9c', 'Island Reporter', '1993-07-02',
    'Sanibel, Florida', 'https://www.digifind-it.com/sanibel/DATA/newspapers/IslandReporter/1993/1993-07-02.pdf#page=37',
    'Printed page 9C, daytime morning and afternoon grids, channel rows',
    '2026-12-18', 'Metadata and link only'
);

INSERT INTO schedule_grid
SELECT 'island-reporter-199307'||day||'-9c','Island Reporter','1993-07-'||day,'Sanibel, Florida',
       'https://www.digifind-it.com/sanibel/DATA/newspapers/IslandReporter/1993/1993-07-'||day||'.pdf#page='||pg,
       'Printed page 9C, daytime morning and afternoon grids, channel rows','2026-12-19','Metadata and link only'
FROM (SELECT '09' day,29 pg UNION ALL SELECT '16',33 UNION ALL SELECT '23',29 UNION ALL SELECT '30',33);

INSERT INTO guide_target VALUES
('san-july93','1993-07-02','island-reporter-19930702-9c','775cdbcf6019d828f9aede8649a8821d43699760e416cd90b2cd9ec1a9b95141',1),
('san-july93','1993-07-09','island-reporter-19930709-9c','87c564dda084509dd9691d8f9a01d962c82d5f55653963458462966885458a9d',1),
('san-july93','1993-07-16','island-reporter-19930716-9c','50acd998f8e766413e11b372242dfe82b9fe806216b5b848c1ee02290b9e899f',1),
('san-july93','1993-07-23','island-reporter-19930723-9c','2f05bfe4b2b768d4386965729fabaeb3e22f805b3df08995b7d0002909fa62cd',1),
('san-july93','1993-07-30','island-reporter-19930730-9c','f74114cfa3214ffb49364505ffda813b207759484041bbda99a1deedf8032304',1);

-- Each page was inspected visually. These five issues have identical target cells.
-- Explicit issue membership prevents new targets from inheriting a prior schedule.
CREATE TEMP TABLE july_cells AS
WITH reviewed(day) AS (VALUES ('02'),('09'),('16'),('23'),('30')),
slots(program_id,channel_label,daypart,local_start) AS (VALUES
    ('sally','2 NBC','morning','09:00'),
    ('maury','5 CBS','morning','09:00'),
    ('springer','2 NBC','morning','10:00'),
    ('geraldo','9 WGN','afternoon','12:00'),
    ('donahue','2 NBC','afternoon','16:00'),
    ('oprah','2 NBC','afternoon','17:00'),
    ('geraldo','7 ABC','afternoon','17:00'))
SELECT 'island-reporter-199307'||day||'-9c' grid_id,slots.* FROM reviewed CROSS JOIN slots;
INSERT INTO schedule_listing SELECT grid_id,program_id,channel_label,daypart FROM july_cells;
INSERT INTO guide_slot SELECT * FROM july_cells;
DROP TABLE july_cells;
