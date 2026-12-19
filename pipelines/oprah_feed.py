"""Reconcile a publisher-selected RSS snapshot. No audio, summaries or titles are retained."""
import argparse
import csv
from datetime import date, datetime, timezone
from email.utils import parsedate_to_datetime
import hashlib
import html
import json
from pathlib import Path
import re
import time
from urllib.request import urlopen
from uuid import UUID
import xml.etree.ElementTree as ET

ROOT = Path(__file__).resolve().parents[1]
URL = "https://feeds.acast.com/public/shows/the-oprah-winfrey-show-the-podcast"
PREFIX = "https://shows.acast.com/the-oprah-winfrey-show-the-podcast/episodes/"
TITLE = "The Oprah Winfrey Show: The Podcast"
TRAILER = "23317d95-3820-4b6f-9f98-ab610121c51c"
MONTHS = "January February March April May June July August September October November December".split()


def parse(raw):
    if len(raw) > 5_000_000 or b"<!DOCTYPE" in raw.upper():
        raise ValueError("Unexpected feed format or size")
    channel = ET.fromstring(raw).find("channel")
    if channel is None or channel.findtext("title") != TITLE:
        raise ValueError("Unexpected series")
    seen = set()
    rows = []
    for item in channel.findall("item"):
        guid = str(UUID(item.findtext("guid", "")))
        if guid in seen:
            raise ValueError("Duplicate feed item")
        seen.add(guid)
        url = item.findtext("link", "")
        if not url.startswith(PREFIX) or not re.fullmatch("[0-9a-f]{24}", url[len(PREFIX):]):
            raise ValueError("Unexpected item link")
        released = parsedate_to_datetime(item.findtext("pubDate", "")).astimezone(timezone.utc).date()
        text = html.unescape(re.sub("<[^>]+>", "", item.findtext("description", ""))).strip()
        match = re.match(r"From ([A-Za-z]+) ([0-9]{1,2}), ([0-9]{4}):", text)
        if match:
            month, day, year = match.groups()
            reference = date(int(year), MONTHS.index(month) + 1, int(day))
            if reference >= released:
                raise ValueError("Retrospective date must precede release")
            kind = "publisher_date"
        elif guid == TRAILER:
            reference, kind = None, "trailer"
        else:
            reference, kind = None, "needs_review"
        rows.append(dict(guid=guid, url=url, released=released.isoformat(), kind=kind,
                         reference_date=reference.isoformat() if reference else None))
    if not rows:
        raise ValueError("Empty feed")
    return sorted(rows, key=lambda r: r["guid"])


def load(db):
    frozen = json.loads((ROOT / "data/oprah_snapshot.json").read_bytes())
    if frozen["url"] != URL or len(frozen["items"]) != frozen["expected"]:
        raise ValueError("Inconsistent feed manifest")
    db.execute("INSERT INTO retrospective_collection VALUES (?,?,?,?,?,?,?)", (
        "oprah-acast", "oprah", URL, frozen["retrieved"], frozen["sha256"], frozen["expected"],
        "Publisher-selected retrospective audio releases. Metadata and links only."))
    db.executemany("""INSERT INTO retrospective_item VALUES
        ('oprah-acast',:guid,:url,:released,:kind,:reference_date)""", frozen["items"])
    with (ROOT / "data/oprah_labels.csv").open(encoding="utf-8", newline="") as src:
        db.executemany("INSERT INTO retrospective_label VALUES (:guid,:section,:label)", csv.DictReader(src))
    if db.execute("""SELECT count(*) FROM retrospective_item i LEFT JOIN retrospective_label l USING(guid)
                     WHERE (i.kind='publisher_date')<>(l.label IS NOT NULL)""").fetchone()[0]:
        raise ValueError("Unreviewed label or trailer contamination")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--refresh", action="store_true", help="Fetch a new comparison copy in runs/")
    args = parser.parse_args()
    folder = ROOT / "runs"
    folder.mkdir(exist_ok=True)
    cached = folder / "oprah.xml"
    if args.refresh:
        for attempt in range(3):
            try:
                with urlopen(URL, timeout=45) as response:
                    raw = response.read(5_000_001)
                parse(raw)
                cached = folder / ("oprah-" + hashlib.sha256(raw).hexdigest() + ".xml")
                cached.write_bytes(raw)
                break
            except (OSError, ValueError, ET.ParseError) as exc:
                with (folder / "oprah-failures.jsonl").open("a", encoding="utf-8") as log:
                    log.write(json.dumps(dict(url=URL, error=str(exc), attempt=attempt+1,
                                              at=datetime.now(timezone.utc).isoformat())) + "\n")
                if attempt == 2:
                    raise
                time.sleep(2**attempt)
    raw = cached.read_bytes()
    rows = parse(raw)
    comparison = dict(url=URL, checked=datetime.now(timezone.utc).isoformat(),
                      sha256=hashlib.sha256(raw).hexdigest(), items=rows)
    (folder / "oprah-check.json").write_text(json.dumps(comparison, indent=2), encoding="utf-8")
    frozen = json.loads((ROOT / "data/oprah_snapshot.json").read_bytes())
    print(len(rows), "items. Exact bytes match:", comparison["sha256"] == frozen["sha256"])
    if rows != frozen["items"]:
        raise SystemExit("Metadata drift. Inspect runs/oprah-check.json before revising the snapshot.")
    print("All retained metadata matches the frozen selection.")


if __name__ == "__main__":
    main()
