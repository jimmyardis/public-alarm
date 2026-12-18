-- A forecast refers to one named measurement series. Keep approximate wording
-- separate from exact point predictions when assessing forecast errors.
CREATE TABLE outcome_series (
    id TEXT PRIMARY KEY,
    episode_id TEXT NOT NULL REFERENCES episode(id),
    source_id TEXT NOT NULL REFERENCES source(id),
    geography TEXT NOT NULL,
    population TEXT NOT NULL,
    metric TEXT NOT NULL,
    unit TEXT NOT NULL,
    locator TEXT NOT NULL,
    method TEXT NOT NULL
);
CREATE TABLE annual_estimate (
    series_id TEXT NOT NULL REFERENCES outcome_series(id),
    year INTEGER NOT NULL CHECK(year BETWEEN 1000 AND 9999),
    value REAL NOT NULL CHECK(value >= 0),
    PRIMARY KEY(series_id, year)
);
CREATE TABLE forecast (
    claim_id TEXT PRIMARY KEY REFERENCES claim(id),
    series_id TEXT NOT NULL REFERENCES outcome_series(id),
    baseline_year INTEGER NOT NULL,
    target_year INTEGER NOT NULL CHECK(target_year > baseline_year),
    reference_value REAL NOT NULL,
    qualifier TEXT NOT NULL CHECK(qualifier IN ('exact','nearly','above','below')),
    assumptions TEXT NOT NULL,
    locator TEXT NOT NULL
);
CREATE VIEW forecast_review AS
SELECT f.*, c.claim_text, c.asserted_at, s.unit, s.population,
       b.value AS baseline_value, t.value AS target_value,
       100.0 * (t.value - b.value) / NULLIF(b.value, 0) AS observed_change_pct,
       CASE WHEN f.qualifier='exact' THEN t.value - f.reference_value END AS point_error
FROM forecast f
JOIN claim c ON c.id=f.claim_id
JOIN outcome_series s ON s.id=f.series_id
LEFT JOIN annual_estimate b ON b.series_id=f.series_id AND b.year=f.baseline_year
LEFT JOIN annual_estimate t ON t.series_id=f.series_id AND t.year=f.target_year;
