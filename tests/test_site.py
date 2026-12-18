from contextlib import closing
from pathlib import Path
import sqlite3
from tempfile import TemporaryDirectory
import unittest

from pipelines.build_database import ROOT, build
from pipelines.export_site import exports


class SiteDataTest(unittest.TestCase):
    def test_site_matches_database_and_preserves_censored_interval(self):
        with TemporaryDirectory() as folder:
            path = Path(folder) / "test.sqlite"
            build(path)
            with closing(sqlite3.connect(path)) as db:
                row = db.execute("""
                    SELECT estimate, lower_qualifier, lower_95, upper_95, precision_note
                    FROM benchmark WHERE id = 'nis2-nonfamily-reported'
                """).fetchone()
                self.assertEqual(row[:4], (12100, "below", 100, 31000))
                self.assertIn("unreliable", row[4])
                for filename, expected in exports(db).items():
                    self.assertEqual((ROOT / filename).read_text(encoding="utf-8"), expected, filename)
