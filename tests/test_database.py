import unittest
import tempfile
import sqlite3
from pathlib import Path
from pipelines.build_database import build


class DatabaseTest(unittest.TestCase):
    def test_fresh_build_and_rebuild(self):
        with tempfile.TemporaryDirectory() as folder:
            destination = Path(folder) / "atlas.sqlite"
            for _ in range(2):
                build(destination)
                db = sqlite3.connect(destination)
                try:
                    self.assertEqual(db.execute("PRAGMA foreign_key_check").fetchall(), [])
                    self.assertEqual(db.execute("SELECT count(*) FROM episode WHERE status='candidate'").fetchone(), (78,))
                    refs = db.execute("""
                        SELECT count(*) FROM broadcast_source JOIN broadcast
                        ON broadcast.id = broadcast_source.broadcast_id
                        WHERE program_id='nbc-special' AND air_date='1988-10-25'
                    """).fetchone()
                    self.assertGreaterEqual(refs[0], 3)
                finally:
                    db.close()
