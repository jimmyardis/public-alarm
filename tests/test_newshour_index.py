from contextlib import closing
import json
from pathlib import Path
import sqlite3
import tempfile
import unittest

from pipelines import aapb, newshour_index
from pipelines.build_database import build


class NewsHourTest(unittest.TestCase):
    def test_adjudication(self):
        row = {"catalog":["1988-01-04"],"air_ids":["19880104"],"codes":[]}
        self.assertEqual(newshour_index.classify(row), "matched")
        row["air_ids"].append("19880101-A")
        self.assertEqual(newshour_index.classify(row), "date conflict")
        row["air_ids"] = ["19880104-B"]
        self.assertEqual(newshour_index.classify(row), "suffix only")
        row["air_ids"] = ["19880230"]
        with self.assertRaises(ValueError):
            newshour_index.classify(row)

    def test_linkage_and_disagreements(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "test.sqlite"
            build(path)
            with closing(sqlite3.connect(path)) as db:
                self.assertEqual(db.execute("""
                    SELECT count(*),sum(hits),count(broadcast_id),count(DISTINCT broadcast_id)
                    FROM nh_index
                """).fetchone(), (118,449,107,107))
                self.assertEqual(db.execute("""
                    SELECT decision,air_ids,broadcast_id FROM nh_index WHERE catalog_date='1988-01-04'
                """).fetchone(), ("date conflict","NH-19880101",None))
                self.assertEqual(db.execute("""
                    SELECT count(*) FROM nh_record r JOIN segment s ON s.broadcast_id=r.broadcast_id
                """).fetchone()[0], 0)
                db.execute("UPDATE broadcast SET air_date='1988-01-14' WHERE id='nh-19880113'")
                self.assertTrue(db.execute("SELECT * FROM nh_violations").fetchall())

    def test_public_metadata_only(self):
        record = b"""<record><header><identifier>cpb-aacip_507-example</identifier></header>
        <metadata><mods xmlns="http://www.loc.gov/mods/v3">
        <titleInfo><title>The MacNeil/Lehrer NewsHour</title></titleInfo>
        <originInfo><dateCreated>1988-01-01</dateCreated></originInfo>
        <abstract>do not retain</abstract></mods></metadata></record>"""
        start = b'<OAI-PMH xmlns="http://www.openarchives.org/OAI/2.0/"><ListRecords>'
        end = b'<resumptionToken>100</resumptionToken></ListRecords></OAI-PMH>'
        results = aapb.parse(start + record + end)
        self.assertEqual(results["items"][0]["dates"], ["1988-01-01"])
        self.assertEqual(results["next"], "100")
        self.assertNotIn("do not retain", json.dumps(results))
        with self.assertRaises(ValueError):
            aapb.parse(start + record + record + end)
        with self.assertRaises(ValueError):
            aapb.parse(b"<html>Verifying connection</html>")

    def test_cache_bound_to_request_and_content(self):
        with tempfile.TemporaryDirectory() as folder:
            path = Path(folder) / "page.json"
            payload = dict(url=aapb.url(None),version=aapb.VERSION,ids=["one"])
            aapb.save(path,payload)
            self.assertEqual(aapb.read(path,None),payload)
            with self.assertRaises(ValueError):
                aapb.read(path,"100")
            path.write_text(path.read_text().replace("one","two"))
            with self.assertRaises(ValueError):
                aapb.read(path,None)
