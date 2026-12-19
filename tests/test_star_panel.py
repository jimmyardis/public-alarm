from pathlib import Path
import json
from tempfile import TemporaryDirectory
import unittest
from unittest.mock import patch

from pipelines.star_panel import collect, fetch, query


def article(number, text):
    return {"truncated_cells": [], "row": {
        "newspaper_name": "Evening star.", "edition": "01", "date": "1918-10-02",
        "article_id": f"{number}_1918-10-02_p1_sn83045462_0001_1918100201_0001",
        "headline": "", "byline": "", "article": text,
    }}


class NewspaperPanelTest(unittest.TestCase):
    def test_multiple_articles_count_once_per_scan(self):
        page = {"rows": [article(1, "Influenza"), article(2, "influenza-like"),
                         article(3, "parainfluenza")], "partial": False, "num_rows_total": 3}
        with TemporaryDirectory() as root, patch("pipelines.star_panel.fetch",
                return_value=(page, {"revision": "test"})):
            collect(10, Path(root))
            summary = Path(root) / "1918-10/summary.json"
            scans = json.loads(summary.read_bytes())["scans"]
            self.assertEqual(len(scans), 1)
            self.assertEqual(len(scans[0]["hits"]), 2)
            page["rows"][1] = page["rows"][0]
            before = summary.read_bytes()
            with self.assertRaises(ValueError):
                collect(10, Path(root))
            self.assertEqual(summary.read_bytes(), before)

    def test_tampered_cached_response(self):
        with TemporaryDirectory() as root:
            folder = Path(root)
            (folder / "0.json").write_bytes(b"{}")
            (folder / "0.receipt").write_text(json.dumps({"url": query(10, 0), "sha256": "invalid"}))
            with self.assertRaisesRegex(ValueError, "mismatch"):
                fetch(folder, 10, 0)
