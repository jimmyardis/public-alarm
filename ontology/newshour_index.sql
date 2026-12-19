-- Indexed search discovery is distinct from sampling and OAI dateCreated.
CREATE TABLE nh_query (
    id TEXT PRIMARY KEY NOT NULL,
    query TEXT NOT NULL,
    blocks INTEGER NOT NULL CHECK(blocks>=0),
    retrieved TEXT NOT NULL CHECK(date(retrieved) IS retrieved)
);
CREATE TABLE nh_record (
    archive_id TEXT PRIMARY KEY NOT NULL,
    url TEXT NOT NULL UNIQUE,
    catalog_date TEXT NOT NULL CHECK(date(catalog_date) IS catalog_date),
    show_code TEXT,
    decision TEXT NOT NULL CHECK(decision IN ('matched','date conflict','suffix only','outside period')),
    broadcast_id TEXT UNIQUE REFERENCES broadcast(id),
    CHECK((decision='matched')=(broadcast_id IS NOT NULL))
);
CREATE TABLE nh_identifier (
    archive_id TEXT NOT NULL REFERENCES nh_record(archive_id),
    air_id TEXT NOT NULL,
    PRIMARY KEY(archive_id,air_id)
);
CREATE TABLE nh_hit (
    query_id TEXT NOT NULL REFERENCES nh_query(id),
    position INTEGER NOT NULL CHECK(position>0),
    archive_id TEXT NOT NULL REFERENCES nh_record(archive_id),
    PRIMARY KEY(query_id,position)
);
CREATE VIEW nh_index AS
SELECT r.*, (SELECT count(*) FROM nh_hit h WHERE h.archive_id=r.archive_id) AS hits,
       (SELECT group_concat(air_id,', ') FROM
          (SELECT air_id FROM nh_identifier i WHERE i.archive_id=r.archive_id ORDER BY air_id)) AS air_ids
FROM nh_record r;
CREATE VIEW nh_violations AS
SELECT r.archive_id AS id FROM nh_record r
LEFT JOIN broadcast b ON b.id=r.broadcast_id
WHERE r.broadcast_id IS NOT NULL AND (
    b.air_date IS NOT r.catalog_date OR b.program_id<>'newshour' OR b.status<>'broadcast_confirmed'
    OR NOT EXISTS (SELECT 1 FROM nh_identifier i WHERE i.archive_id=r.archive_id
                   AND i.air_id='NH-'||replace(r.catalog_date,'-',''))
    OR EXISTS (SELECT 1 FROM nh_identifier i WHERE i.archive_id=r.archive_id
               AND substr(i.air_id,4,8)<>replace(r.catalog_date,'-',''))
    OR NOT EXISTS (SELECT 1 FROM broadcast_source s WHERE s.broadcast_id=b.id AND s.url=r.url)
)
UNION ALL
SELECT archive_id FROM nh_hit h JOIN nh_query q ON q.id=h.query_id WHERE h.position>q.blocks;
