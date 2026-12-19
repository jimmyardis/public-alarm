import sqlite3
import unittest

from pipelines.build_database import ROOT


class PortrayalTests(unittest.TestCase):
    def setUp(self):
        db = self.db = sqlite3.connect(":memory:")
        self.addCleanup(db.close)
        for path in ("ontology/schema.sql", "ontology/portrayal.sql"):
            db.executescript((ROOT/path).read_text(encoding="utf8"))
        db.execute("INSERT INTO episode(id,title) VALUES ('apa-0080','LA')")
        db.executescript((ROOT/"data/la_trauma.sql").read_text(encoding="utf8"))

    def test_largest_accidental_pair(self):
        db = self.db
        self.assertEqual(db.execute("SELECT count(*) FROM portrayal_pairs").fetchone(), (110,))
        self.assertEqual(db.execute("""
            SELECT code,compatible_min,compatible_max FROM portrayal_bounds
            WHERE accidental ORDER BY deaths DESC LIMIT 2
        """).fetchall(), [('E810-E819',138,138),('E850-E869',5,5)])
        self.assertEqual(db.execute("""
            SELECT gap_pp FROM portrayal_pairs WHERE focal='E850-E869' AND comparator='E810-E819'
        """).fetchone(), (-60,))
        self.assertEqual(db.execute("SELECT month FROM portrayal_month ORDER BY month").fetchall(),
                         [('1996-11',), ('1997-03',), ('1997-05',)])

    def test_rounding_missing_and_impossible(self):
        db = self.db
        db.execute("UPDATE portrayal_cause SET shown_pct=0 WHERE deaths=1")
        self.assertIsNone(db.execute("""
            SELECT proportion_ratio FROM portrayal_pairs WHERE comparator='E900-E909'
        """).fetchone()[0])
        db.execute("UPDATE portrayal_cause SET shown_pct=50 WHERE deaths=1")
        self.assertEqual(db.execute("SELECT code FROM portrayal_violations").fetchall(), [('E900-E909',)])
        db.execute("UPDATE portrayal_cause SET deaths=2000 WHERE deaths=1")
        self.assertEqual(db.execute("""
            SELECT compatible_min,compatible_max FROM portrayal_bounds WHERE deaths=2000
        """).fetchone(), (999,1000))
        with self.assertRaises(sqlite3.IntegrityError):
            db.execute("UPDATE portrayal_cause SET deaths=0")
        with self.assertRaises(sqlite3.IntegrityError):
            db.execute("UPDATE portrayal_month SET month='1997-16'")

    def test_no_cross_frame_pairing(self):
        self.db.execute("""
            INSERT INTO portrayal_frame SELECT 'fixture',episode_id,source_id,locator,
                geography,panel,broadcasts,weekdays,mortality,deduplication,exclusions
            FROM portrayal_frame
        """)
        self.db.execute("INSERT INTO portrayal_cause VALUES('fixture','test','test',1,1,0)")
        self.assertEqual(self.db.execute("SELECT count(*) FROM portrayal_pairs").fetchone(), (110,))
        self.assertEqual(self.db.execute("SELECT * FROM portrayal_violations").fetchall(), [('fixture',None)])
