CREATE TABLE retrospective_collection (
    id TEXT PRIMARY KEY NOT NULL,
    program_id TEXT NOT NULL REFERENCES program(id),
    feed_url TEXT NOT NULL,
    retrieved TEXT NOT NULL CHECK(date(retrieved) IS retrieved),
    sha256 TEXT NOT NULL CHECK(length(sha256)=64 AND sha256 NOT GLOB '*[^0-9a-f]*'),
    expected INTEGER NOT NULL CHECK(expected>0),
    scope TEXT NOT NULL
);
CREATE TABLE retrospective_item (
    collection_id TEXT NOT NULL REFERENCES retrospective_collection(id),
    guid TEXT PRIMARY KEY NOT NULL,
    url TEXT NOT NULL UNIQUE CHECK(url LIKE 'https://%'),
    released TEXT NOT NULL CHECK(date(released) IS released),
    kind TEXT NOT NULL CHECK(kind IN ('publisher_date','trailer','needs_review')),
    reference_date TEXT CHECK(reference_date IS NULL OR
        (date(reference_date) IS reference_date AND reference_date<released)),
    CHECK((kind='publisher_date')=(reference_date IS NOT NULL))
);
CREATE TABLE retrospective_label (
    guid TEXT PRIMARY KEY NOT NULL REFERENCES retrospective_item(guid),
    section TEXT NOT NULL CHECK(length(trim(section))>0),
    label TEXT NOT NULL CHECK(length(trim(label))>0)
);
CREATE VIEW retrospective_catalog AS
SELECT c.program_id,i.guid,i.url,i.reference_date,i.released,l.section,l.label
FROM retrospective_item i JOIN retrospective_collection c ON c.id=i.collection_id
JOIN retrospective_label l USING(guid) WHERE i.kind='publisher_date';
