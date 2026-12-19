-- A recurring grid can support several carriage observations without
-- establishing any individual episode date or transmission.
CREATE TABLE schedule_grid (
    id TEXT PRIMARY KEY,
    publication TEXT NOT NULL,
    issue_date TEXT NOT NULL,
    market TEXT NOT NULL,
    url TEXT NOT NULL,
    locator TEXT NOT NULL,
    retrieved_at TEXT NOT NULL,
    rights TEXT NOT NULL
);
CREATE TABLE schedule_listing (
    grid_id TEXT NOT NULL REFERENCES schedule_grid(id),
    program_id TEXT NOT NULL REFERENCES program(id),
    channel_label TEXT NOT NULL,
    daypart TEXT NOT NULL CHECK (daypart IN ('morning', 'afternoon', 'evening')),
    PRIMARY KEY (grid_id, program_id, channel_label, daypart)
);

-- Each target is a planned lookup, even when the actual schedule is unknown.
CREATE TABLE sample_target (
    panel_id TEXT NOT NULL,
    program_id TEXT NOT NULL REFERENCES program(id),
    target_date TEXT NOT NULL CHECK(date(target_date) IS target_date),
    broadcast_id TEXT,
    review_scope TEXT NOT NULL CHECK(review_scope IN ('unlocated','metadata','excerpt','full')),
    PRIMARY KEY(panel_id, program_id, target_date),
    CHECK((broadcast_id IS NULL) = (review_scope = 'unlocated')),
    FOREIGN KEY(broadcast_id, program_id, target_date) REFERENCES broadcast(id, program_id, air_date)
);
CREATE UNIQUE INDEX broadcast_date_key ON broadcast(id, program_id, air_date);
CREATE VIEW sample_coverage AS
    SELECT panel_id, program_id, count(*) AS targets, count(broadcast_id) AS located,
           sum(review_scope = 'excerpt') AS partial_reviews,
           sum(review_scope = 'full') AS full_reviews
    FROM sample_target GROUP BY panel_id, program_id;

-- A target date belongs to the guide issue. It is never a transmission date.
CREATE TABLE guide_target (
    panel TEXT NOT NULL,
    issue_date TEXT NOT NULL CHECK(date(issue_date) IS issue_date),
    grid_id TEXT UNIQUE REFERENCES schedule_grid(id),
    digest TEXT CHECK(length(digest)=64 AND digest NOT GLOB '*[^0-9a-f]*'),
    reviewed INTEGER NOT NULL CHECK(reviewed IN (0,1)),
    PRIMARY KEY(panel,issue_date),
    CHECK((grid_id IS NULL)=(digest IS NULL)),
    CHECK(reviewed=0 OR grid_id IS NOT NULL)
);
CREATE TABLE guide_slot (
    grid_id TEXT NOT NULL,
    program_id TEXT NOT NULL,
    channel_label TEXT NOT NULL,
    daypart TEXT NOT NULL,
    local_start TEXT NOT NULL CHECK(length(local_start)=5 AND time(local_start) IS NOT NULL
        AND ((daypart='morning' AND local_start<'12:00')
          OR (daypart='afternoon' AND local_start>='12:00' AND local_start<'18:00')
          OR (daypart='evening' AND local_start>='18:00' AND local_start<'24:00'))),
    PRIMARY KEY(grid_id,channel_label,local_start),
    FOREIGN KEY(grid_id,program_id,channel_label,daypart)
        REFERENCES schedule_listing(grid_id,program_id,channel_label,daypart)
);
CREATE VIEW guide_coverage AS
SELECT panel,count(*) AS targets,count(grid_id) AS located,sum(reviewed) AS reviewed
FROM guide_target GROUP BY panel;
