"""Portable, independently buildable census. All inputs are versioned metadata."""
import csv
import json
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
TABLES = (
    "census_source", "census_place", "media_entity", "media_identity",
    "media_link", "media_presence", "census_coverage", "census_member",
    "directory_section", "directory_item", "directory_dispute", "outlet_event",
    "license_review", "license_audit",
    "radio_reference", "distribution_dispute",
    "distribution_panel", "distribution_page", "distribution_listing",
    "distribution_signals", "distribution_counts", "distribution_match", "distribution_changes",
    "census_audit", "census_stages", "station_listing", "roster_comparison", "station_crosswalk",
)


def validate(db):
    errors = db.execute("""
        SELECT * FROM census_violations
        UNION ALL SELECT * FROM directory_violations
        UNION ALL SELECT * FROM distribution_violations
        UNION ALL SELECT * FROM license_violations
    """).fetchall()
    if errors:
        raise ValueError(f"Census validation failed: {list(map(tuple, errors))}")
    invalid_frames = db.execute("""
        WITH comparison_frames AS (
            SELECT primary_frame AS id FROM roster_comparison
            UNION SELECT comparison_frame FROM roster_comparison
        )
        SELECT f.id FROM comparison_frames c JOIN census_frame f ON f.id=c.id
        LEFT JOIN station_observation l ON l.frame_id=f.id
        GROUP BY f.id HAVING f.design<>'roster' OR count(l.entry_key)<>f.expected
            OR count(DISTINCT l.callsign)<>f.expected
            OR (f.medium='radio' AND count(l.frequency_khz)<>f.expected)
            OR (f.medium='television' AND count(l.channel)<>f.expected)
            OR f.medium NOT IN ('radio','television')
        UNION ALL
        SELECT c.id FROM roster_comparison c
        JOIN census_frame a ON a.id=c.primary_frame
        JOIN census_frame b ON b.id=c.comparison_frame
        WHERE a.medium<>b.medium
    """).fetchall()
    if invalid_frames:
        raise ValueError("Incomplete or ambiguous station roster")
    parents = dict(db.execute("SELECT id, parent_id FROM census_place"))
    for place in parents:
        visited = set()
        while place is not None:
            if place in visited:
                raise ValueError(f"Geography cycle at {place}")
            visited.add(place)
            place = parents[place]


def load(db):
    for filename in ("ontology/census.sql", "data/census.sql", "data/miami_1988.sql", "data/florida_1989.sql",
                     "data/florida_contacts.sql", "data/miami_radio.sql",
                     "ontology/distribution.sql", "data/distribution.sql", "data/florida_fm.sql",
                     "ontology/licensing.sql", "data/miami_licenses.sql", "data/syndicators.sql"):
        db.executescript((ROOT / filename).read_text(encoding="utf-8"))
    with (ROOT / "data/dolphins_distribution.csv").open(encoding="utf-8", newline="") as src:
        rows = csv.reader(src)
        columns = [r[1] for r in db.execute("PRAGMA table_info(distribution_listing)")]
        if next(rows, None) != columns:
            raise ValueError("Unexpected distribution columns")
        db.executemany("INSERT INTO distribution_listing VALUES (?,?,?,?,?,?,?)", rows)
    validate(db)


def dataset(db):
    cursor = db.cursor()
    cursor.row_factory = sqlite3.Row
    result = {"schema_version": 1}
    for table in TABLES:
        result[table] = [dict(row) for row in cursor.execute(f"SELECT * FROM {table} ORDER BY 1,2,3")]
    return result


def javascript(db):
    return "const census = " + json.dumps(dataset(db), indent=2) + ";\n"


if __name__ == "__main__":
    from contextlib import closing
    with closing(sqlite3.connect(":memory:")) as connection:
        load(connection)
        print(json.dumps(dataset(connection), indent=2))
