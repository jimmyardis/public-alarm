import json
import sqlite3
from contextlib import closing
import unittest

from pipelines import oprah_feed as feed


def item(description, guid="4cf57988-2f37-43d0-9134-0278b15ee649"):
    return f"""<item><guid>{guid}</guid><link>{feed.PREFIX}0123456789abcdef01234567</link>
        <pubDate>Tue, 24 Aug 2021 05:00:00 GMT</pubDate>
        <description>{description}</description></item>"""


def parse(entries):
    return feed.parse(f"<rss><channel><title>{feed.TITLE}</title>{entries}</channel></rss>".encode())


class RetrospectiveTest(unittest.TestCase):
    def test_only_leading_date_counts(self):
        row = parse(item("An interview on June 4, 1988: example"))[0]
        self.assertIsNone(row["reference_date"])
        self.assertEqual(row["kind"], "needs_review")
        row = parse(item("From June 4, 1988: revisited July 7, 2011"))[0]
        self.assertEqual((row["reference_date"], row["released"]), ("1988-06-04","2021-08-24"))
        self.assertNotIn("description", row)
        self.assertEqual(parse(item("Trailer", feed.TRAILER))[0]["kind"], "trailer")

    def test_duplicate_and_invalid_sources(self):
        with self.assertRaisesRegex(ValueError, "Duplicate"):
            parse(item("Unknown") * 2)
        with self.assertRaises(ValueError):
            parse(item("From February 29, 1989: invalid date"))
        with self.assertRaises(ValueError):
            parse(item("From June 2, 2022: after release"))
        with self.assertRaisesRegex(ValueError, "Unexpected item"):
            parse(item("Other").replace(feed.PREFIX, "https://example.org/"))

    def test_snapshot_lives_outside_airing_counts(self):
        with closing(sqlite3.connect(":memory:")) as db:
            db.executescript((feed.ROOT / "ontology/broadcast.sql").read_text())
            db.executescript((feed.ROOT / "ontology/retrospective.sql").read_text())
            db.execute("INSERT INTO program VALUES ('oprah','Oprah','daytime talk')")
            feed.load(db)
            self.assertEqual(db.execute("SELECT count(*) FROM broadcast").fetchone(), (0,))
            self.assertEqual(db.execute("""
                SELECT count(*),count(DISTINCT reference_date),sum(reference_date<'2000'),
                    sum(reference_date LIKE '1988-%') FROM retrospective_catalog
            """).fetchone(), (87,87,38,4))
            self.assertEqual(db.execute("SELECT count(*) FROM retrospective_item").fetchone(), (88,))
            frozen = json.loads((feed.ROOT / "data/oprah_snapshot.json").read_bytes())
            for row in frozen["items"]:
                self.assertEqual(set(row), {"url","guid","released","reference_date","kind"})
                self.assertTrue(row["url"].startswith(feed.PREFIX))
