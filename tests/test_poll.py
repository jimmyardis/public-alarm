from tempfile import TemporaryDirectory
import sqlite3
import unittest

from pipelines.build_database import build
from pathlib import Path


class PollTests(unittest.TestCase):
    def setUp(self):
        folder = TemporaryDirectory()
        self.addCleanup(folder.cleanup)
        path = Path(folder.name) / "test.sqlite"
        build(path)
        self.db = sqlite3.connect(path)
        self.addCleanup(self.db.close)

    def test_y2k_waves(self):
        rows = self.db.execute("""
            SELECT field_start,sample_size,count(*),count(item_base),
                   max(CASE WHEN scope='general' THEN pct END),
                   max(CASE WHEN scope='personal' THEN pct END)
            FROM poll_series WHERE episode_id='apa-0040' GROUP BY field_start,sample_size
            ORDER BY field_start
        """).fetchall()
        self.assertEqual(len(rows), 5)
        self.assertEqual(rows[0], ('1998-12-09',1032,3,0,34,14))
        self.assertEqual(rows[-1], ('1999-12-16',1010,3,0,7,3))
        self.assertEqual(self.db.execute("""
            SELECT count(*),count(DISTINCT incident_id) FROM case_timeline
            WHERE episode_id='apa-0040' AND incident_id IS NOT NULL
        """).fetchone(), (3,2))

    def test_poll_validation(self):
        for statement in ("UPDATE poll_result SET pct=101",
                          "UPDATE poll_wave SET field_start='1998-45-65'",
                          "UPDATE poll_wave SET field_start='2000-01-01'",
                          "INSERT INTO poll_result SELECT * FROM poll_result"):
            with self.assertRaises(sqlite3.IntegrityError):
                self.db.execute(statement)
        self.db.execute("UPDATE poll_result SET item_base=1011 WHERE wave_id='wave-3394'")
        self.assertEqual(len(self.db.execute("SELECT * FROM poll_violations").fetchall()), 3)
        self.db.execute("UPDATE poll_result SET item_base=NULL")
        self.db.execute("UPDATE source SET published_at='1999-12-17' WHERE id='g3394'")
        self.assertEqual(len(self.db.execute("SELECT * FROM poll_violations").fetchall()), 3)
