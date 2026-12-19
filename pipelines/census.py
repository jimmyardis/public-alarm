"""Portable, independently buildable census. All inputs are versioned metadata."""
import json
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
TABLES = (
    "census_source", "census_place", "media_entity", "media_identity",
    "media_link", "media_presence", "census_coverage", "census_member",
    "directory_section", "directory_item", "directory_dispute", "outlet_event",
    "census_audit", "census_stages", "station_listing", "roster_comparison", "station_crosswalk",
)


def validate(db):
    errors = db.execute("SELECT * FROM census_violations UNION ALL SELECT * FROM directory_violations").fetchall()
    if errors:
        raise ValueError(f"Census validation failed: {list(map(tuple, errors))}")
    invalid_frames = db.execute("""
        WITH comparison_frames AS (
            SELECT primary_frame AS id FROM roster_comparison
            UNION SELECT comparison_frame FROM roster_comparison
        )
        SELECT f.id FROM comparison_frames c JOIN census_frame f ON f.id=c.id
        LEFT JOIN station_listing l ON l.frame_id=f.id
        GROUP BY f.id HAVING f.design<>'roster' OR count(l.entry_key)<>f.expected
            OR count(DISTINCT CASE WHEN l.entry_key LIKE '%-TV'
                 THEN substr(l.entry_key,1,length(l.entry_key)-3) ELSE l.entry_key END)<>f.expected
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
                     "data/florida_contacts.sql"):
        db.executescript((ROOT / filename).read_text(encoding="utf-8"))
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
