"""Build a queryable research database from the versioned source files."""
import csv
import os
from pathlib import Path
import sqlite3
import tempfile

from pipelines import census, oprah_feed, newshour_index, nh_panel

ROOT = Path(__file__).resolve().parents[1]


def build(destination):
    destination = Path(destination)
    destination.parent.mkdir(parents=True, exist_ok=True)
    fd, temp = tempfile.mkstemp(dir=destination.parent)
    os.close(fd)
    try:
        conn = sqlite3.connect(temp)
        try:
            for name in (
                "ontology/schema.sql", "ontology/broadcast.sql",
                "ontology/schedule.sql", "ontology/benchmark.sql",
                "ontology/forecast.sql", "ontology/retrospective.sql", "ontology/newshour_index.sql",
                "ontology/nh_panel.sql", "ontology/poll.sql", "ontology/portrayal.sql",
            ):
                conn.executescript((ROOT / name).read_text(encoding="utf-8"))
            for table, file in (("episode", "episodes"), ("program", "programs")):
                with (ROOT / f"data/{file}.csv").open(encoding="utf-8", newline="") as src:
                    rows = csv.DictReader(src)
                    columns = ", ".join(rows.fieldnames)
                    values = ", ".join(":" + key for key in rows.fieldnames)
                    conn.executemany(f"INSERT INTO {table} ({columns}) VALUES ({values})", rows)
            for name in (
                "broadcast_records.sql", "schedule_records.sql",
                "newshour.sql", "missing_children.sql", "youth_crime.sql", "y2k.sql", "la_trauma.sql",
            ):
                conn.executescript((ROOT / "data" / name).read_text(encoding="utf-8"))
            if conn.execute("SELECT * FROM poll_violations").fetchall():
                raise ValueError("Invalid poll base or field dates")
            if conn.execute("SELECT * FROM portrayal_violations").fetchall():
                raise ValueError("Invalid portrayal frame or percentage")
            newshour_index.load(conn)
            nh_panel.load(conn)
            oprah_feed.load(conn)
            census.load(conn)
            for name in ("ontology/carriage.sql", "data/carriage.sql"):
                conn.executescript((ROOT / name).read_text(encoding="utf-8"))
            errors = conn.execute("SELECT * FROM guide_violations").fetchall()
            if errors:
                raise ValueError(f"Guide validation failed: {errors}")
            missing = conn.execute("""
                SELECT id FROM program_carriage c WHERE NOT EXISTS (
                    SELECT 1 FROM media_presence p WHERE p.outlet_id=c.outlet_id
                    AND p.status='documented'
                    AND CAST(substr(c.period,1,4) AS INTEGER) BETWEEN p.first_year AND p.last_year
                )
            """).fetchall()
            if missing:
                raise ValueError(f"Carriage without dated outlet evidence: {missing}")
            if conn.execute("PRAGMA integrity_check").fetchone() != ("ok",):
                raise ValueError("Database failed integrity check")
        finally:
            conn.close()
        os.replace(temp, destination)
    finally:
        Path(temp).unlink(missing_ok=True)


if __name__ == "__main__":
    build(ROOT / "runs/atlas.sqlite")
