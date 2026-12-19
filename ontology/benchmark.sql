CREATE TABLE benchmark (
    id TEXT PRIMARY KEY,
    episode_id TEXT NOT NULL REFERENCES episode(id),
    source_id TEXT NOT NULL REFERENCES source(id),
    locator TEXT NOT NULL,
    reference_year INTEGER NOT NULL,
    geography TEXT NOT NULL,
    population TEXT NOT NULL,
    measure TEXT NOT NULL,
    unit TEXT NOT NULL,
    estimate INTEGER NOT NULL CHECK(estimate >= 0),
    lower_95 INTEGER NOT NULL CHECK(lower_95 >= 0),
    upper_95 INTEGER NOT NULL,
    lower_qualifier TEXT NOT NULL CHECK(lower_qualifier IN ('exact','below')),
    precision_note TEXT,
    CHECK(lower_95 <= estimate AND estimate <= upper_95)
);
