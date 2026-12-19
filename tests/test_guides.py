"""Recheck July issue provenance and the difference between slots and transmissions."""
import sqlite3
from pathlib import Path
from tempfile import TemporaryDirectory
import unittest

from pipelines.build_database import build


class GuideTest(unittest.TestCase):
    def setUp(self):
        tmp = TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        path = Path(tmp.name) / 'test.sqlite'
        build(path)
        self.db = sqlite3.connect(path)
        self.addCleanup(self.db.close)

    def test_five_fridays_separate_from_transmissions(self):
        self.assertEqual(self.db.execute("SELECT * FROM guide_coverage").fetchall(),
                         [('san-july93', 5, 5, 5)])
        self.assertEqual(self.db.execute("""
            SELECT issue_date,count(*),count(DISTINCT program_id),count(DISTINCT channel_label)
            FROM guide_observations GROUP BY issue_date ORDER BY issue_date
        """).fetchall(), [(f'1993-07-{day:02d}',7,6,4) for day in (2,9,16,23,30)])
        self.assertEqual(self.db.execute("""
            SELECT DISTINCT local_start,channel_label FROM guide_observations
            WHERE program_id='geraldo' ORDER BY local_start
        """).fetchall(), [('12:00','9 WGN'),('17:00','7 ABC')])
        self.assertEqual(self.db.execute("""
            SELECT count(*) FROM broadcast WHERE air_date LIKE '1993-07-%'
        """).fetchone(), (0,))

    def test_multiple_sources_do_not_multiply_slots(self):
        self.assertEqual(self.db.execute("""
            SELECT count(*),count(DISTINCT program_id),count(DISTINCT distributor_id)
            FROM syndication_sources WHERE reference_year=1993
        """).fetchone(), (8,6,4))
        self.db.execute("UPDATE program_distribution SET distributor_id='wiod' WHERE program_id='maury'")
        self.assertEqual(self.db.execute("SELECT * FROM guide_violations").fetchall(),
                         [('maury','invalid distributor')])

    def test_grid_review_gaps(self):
        self.db.execute("DELETE FROM guide_slot WHERE program_id='maury'")
        self.assertEqual(self.db.execute("SELECT count(*) FROM guide_violations").fetchone(), (5,))
        self.db.execute("UPDATE guide_target SET reviewed=0 WHERE issue_date='1993-07-02'")
        self.assertEqual(self.db.execute("SELECT reviewed FROM guide_coverage").fetchone(), (4,))
        with self.assertRaises(sqlite3.IntegrityError):
            self.db.execute("UPDATE guide_slot SET local_start='14:00' WHERE daypart='morning'")


class ScanTest(unittest.TestCase):
    def test_download_retry_and_preservation(self):
        from hashlib import sha256
        from io import BytesIO
        from unittest.mock import patch
        from pipelines.sanibel import verify

        with TemporaryDirectory() as folder, patch("pipelines.sanibel.time.sleep"), patch(
            "pipelines.sanibel.urlopen", side_effect=[TimeoutError(), BytesIO(b"scan")]
        ) as fetch:
            args = (Path(folder), "1993-07-09", "https://example.org/scan", sha256(b"scan").hexdigest())
            with self.assertRaises(FileNotFoundError):
                verify(*args)
            self.assertEqual(verify(*args, download=True), "retrieved")
            self.assertEqual(verify(*args, download=True), "cached")
            path = Path(folder) / "san19930709.pdf"
            path.write_bytes(b"changed")
            with self.assertRaisesRegex(ValueError, "preserving"):
                verify(*args, download=True)
            self.assertEqual(path.read_bytes(), b"changed")
            self.assertEqual(fetch.call_count, 2)
