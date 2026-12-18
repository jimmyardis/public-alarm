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
