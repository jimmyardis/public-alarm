"""Portable, independently buildable census. All inputs are versioned metadata."""
import json
from pathlib import Path
import sqlite3

ROOT = Path(__file__).resolve().parents[1]
TABLES = (
    "census_source", "census_place", "media_entity", "media_identity",
    "media_link", "media_presence", "census_coverage", "census_member",
    "census_audit", "census_stages",
)


def validate(db):
    errors = db.execute("SELECT * FROM census_violations").fetchall()
    if errors:
        raise ValueError(f"Census validation failed: {list(map(tuple, errors))}")
    parents = dict(db.execute("SELECT id, parent_id FROM census_place"))
    for place in parents:
        visited = set()
        while place is not None:
            if place in visited:
                raise ValueError(f"Geography cycle at {place}")
            visited.add(place)
            place = parents[place]


def load(db):
    for filename in ("ontology/census.sql", "data/census.sql"):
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
