from collections import Counter
from contextlib import closing
from datetime import date
from pathlib import Path
import sqlite3
import tempfile
import unittest

from pipelines import aapb, nh_panel
from pipelines.build_database import build


class QuarterTest(unittest.TestCase):
    def test_calendar_strata(self):
        rows = list(nh_panel.draw())
        self.assertEqual(len(rows), 300)
        self.assertEqual(len({row[-1] for row in rows}), 300)
        self.assertEqual(set(Counter((y,q) for y,q,*_ in rows).values()), {5})
        for y,q,wd,n,day in rows:
            d = date.fromisoformat(day)
            self.assertEqual((d.year,(d.month-1)//3+1,d.weekday()), (y,q,wd))
            self.assertIn(n, [12,13,14])
        self.assertEqual(sum(r[3] for r in rows if r[0]==1988), 261)

    def test_institution_and_series_required(self):
        item = dict(titles=["Convention"],hosts=["The MacNeil/Lehrer NewsHour"],
                    institutions=["NewsHour Productions"],dates=["1988-08-17"])
        self.assertTrue(nh_panel.candidate(item))
        for update in (dict(institutions=[]),dict(dates=["1984-05-01"]),dict(hosts=[])):
            self.assertFalse(nh_panel.candidate({**item,**update}))

    def test_duplicated_pages_do_not_inflate_dates(self):
        with tempfile.TemporaryDirectory() as folder:
            f = Path(folder)
            key = "cpb-aacip_507-test"
            item = dict(id=key,titles=["The MacNeil/Lehrer NewsHour"],hosts=[],
                        institutions=["NewsHour Productions"],dates=["1988-01-01"],
                        identifiers=["http://americanarchive.org/catalog/cpb-aacip-507-test"])
            for n in range(2):
                data = dict(url=aapb.url(None if n==0 else "token"),retrieved="2026-12-19",
                            ids=[key],items=[item],sha256="0"*64,version=aapb.VERSION,
                            next="token" if n==0 else None)
                aapb.save(f/f"{n:05}.json",data)
            result = nh_panel.snapshot(f,2)
            self.assertEqual((len(result["records"]),result["repeated"]), (1,1))
            item["dates"] = ["1988-01-02"]
            aapb.save(f/"00001.json",data)
            with self.assertRaisesRegex(ValueError,"Conflicting"):
                nh_panel.snapshot(f,2)

    def test_coverage_preserves_multiple_candidates_and_unknowns(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "panel.sqlite"
            build(path)
            with closing(sqlite3.connect(path)) as db:
                self.assertEqual(dict(db.execute("""
                    SELECT panel,count(*) FROM nh_target_evidence GROUP BY panel
                """)), {"quarterly":300,"fall-1988-pilot":5,"weekdays-1988":261})
                self.assertGreaterEqual(db.execute("""
                    SELECT count(*) FROM nh_reconciliation WHERE created='1988-08-17'
                """).fetchone()[0],2)
                self.assertEqual(db.execute("""
                    SELECT confirmed,held FROM nh_target_evidence
                    WHERE panel='weekdays-1988' AND target_date='1988-01-04'
                """).fetchone(),(0,1))
                self.assertEqual(db.execute("""
                    SELECT sum(confirmed>0),sum(any_review) FROM nh_target_evidence
                    WHERE panel='fall-1988-pilot'
                """).fetchone(),(2,2))
                self.assertEqual(db.execute("""
                    SELECT count(*) FROM nh_reconciliation WHERE broadcast_id IS NOT NULL
                    AND archive_id NOT IN (SELECT archive_id FROM nh_record)
                    AND archive_id NOT IN ('cpb-aacip/507-833mw2907h','cpb-aacip/507-0p0wp9tm5k')
                """).fetchone()[0],0)
