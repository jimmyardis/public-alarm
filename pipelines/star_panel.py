"""Collect the 1918 Evening Star article panel, preserving every query receipt."""
import argparse
import calendar
import csv
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import time
from urllib.parse import urlencode
from urllib.request import urlopen

from pipelines.american_stories_pilot import TERM

API = "https://datasets-server.huggingface.co/filter?"
PAGE_SIZE = 100


def query(month, offset):
    start = f"1918-{month:02d}-01"
    end = f"1918-{month:02d}-{calendar.monthrange(1918, month)[1]}"
    where = f""""date">='{start}' AND "date"<='{end}' AND "newspaper_name"='Evening star.'"""
    return API + urlencode(dict(dataset="biglam/AmericanStories-parquet",
                                config="1918", split="train", where=where,
                                length=PAGE_SIZE, offset=offset))


def fetch(folder, month, offset):
    url = query(month, offset)
    path = folder / f"{offset}.json"
    receipt = folder / f"{offset}.receipt"
    if path.exists() and receipt.exists():
        meta = json.loads(receipt.read_bytes())
        raw = path.read_bytes()
        if meta["url"] != url or hashlib.sha256(raw).hexdigest() != meta["sha256"]:
            raise ValueError(f"Cached response mismatch at {offset}")
        return json.loads(raw), meta
    for attempt in range(4):
        try:
            time.sleep(1.5 * 2**attempt)
            with urlopen(url, timeout=45) as response:
                raw = response.read()
                revision = response.headers.get("X-Revision")
            data = json.loads(raw)
            if data["partial"] or not data["rows"]:
                raise ValueError("Empty or partial response")
            meta = dict(url=url, revision=revision, sha256=hashlib.sha256(raw).hexdigest(),
                        retrieved_at=datetime.now(timezone.utc).isoformat())
            for target, content in [(path, raw), (receipt, json.dumps(meta).encode())]:
                temp = target.with_suffix(target.suffix + ".tmp")
                temp.write_bytes(content)
                temp.replace(target)
            return data, meta
        except (OSError, ValueError) as error:
            with (folder / "failures.jsonl").open("a", encoding="utf-8") as log:
                log.write(json.dumps(dict(url=url, error=str(error), attempt=attempt+1,
                                          time=datetime.now(timezone.utc).isoformat())) + "\n")
            if attempt == 3:
                raise


def collect(month, root):
    period = f"1918-{month:02d}"
    folder = root / period
    folder.mkdir(parents=True, exist_ok=True)
    first, initial = fetch(folder, month, 0)
    total = first["num_rows_total"]
    scans = {}
    seen = set()
    receipts = []
    for offset in range(0, total, PAGE_SIZE):
        data, meta = (first, initial) if offset == 0 else fetch(folder, month, offset)
        if (data["partial"] or data["num_rows_total"] != total
                or len(data["rows"]) != min(PAGE_SIZE, total-offset)
                or meta["revision"] != initial["revision"]):
            raise ValueError(f"Unstable page at {period} offset {offset}")
        receipts.append(meta)
        for record in data["rows"]:
            row = record["row"]
            article = row["article_id"]
            if (not row["date"].startswith(period + "-") or record["truncated_cells"]
                    or row["newspaper_name"] != "Evening star." or article in seen):
                raise ValueError(f"Invalid or duplicate article {article}")
            seen.add(article)
            if "_sn83045462_" not in article:
                continue
            scan = article.split("_sn83045462_", 1)[1]
            if not re.fullmatch(r"\d+_" + row["date"].replace("-", "") + row["edition"] + r"_\d+", scan):
                raise ValueError(f"Scan identifier mismatch {scan}")
            entry = scans.setdefault(scan, dict(date=row["date"], edition=row["edition"],
                                                scan_id=scan, articles=0, hits=[]))
            entry["articles"] += 1
            if TERM.search(" ".join(row[k] or "" for k in ("headline", "byline", "article"))):
                entry["hits"].append(article)
    if not scans:
        raise ValueError(f"No matching LCCN for {period}")
    result = dict(month=period, receipts=receipts, scans=sorted(scans.values(), key=lambda x: (x["date"], x["scan_id"])))
    temp = folder / "summary.tmp"
    temp.write_text(json.dumps(result, indent=2), encoding="utf-8")
    temp.replace(folder / "summary.json")
    print(period, total, "rows", len(scans), "scans", len({s["date"] for s in scans.values()}),
          "dates", sum(bool(s["hits"]) for s in scans.values()), "matched scans", flush=True)


def publish_inventory(summary_path, directory):
    """Export only identifiers and source receipts from a complete collection."""
    data = json.loads(summary_path.read_bytes())
    name = "evening-star-" + data["month"]
    directory.mkdir(parents=True, exist_ok=True)
    target = directory / (name + "-scans.csv")
    temp = target.with_suffix(".tmp")
    with temp.open("w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output, lineterminator="\n")
        writer.writerow(["date", "edition", "scan_id", "articles", "influenza_article_ids"])
        for scan in data["scans"]:
            writer.writerow([scan["date"], scan["edition"], scan["scan_id"],
                             scan["articles"], "|".join(sorted(scan["hits"]))])
    temp.replace(target)
    receipts = directory / (name + "-receipts.json")
    temp = receipts.with_suffix(".tmp")
    temp.write_text(json.dumps(data["receipts"], indent=2) + "\n", encoding="utf-8")
    temp.replace(receipts)


if __name__ == "__main__":
    parser = argparse.ArgumentParser()
    parser.add_argument("months", type=int, choices=range(1, 13), nargs="+")
    parser.add_argument("--export", action="store_true", help="Write scan inventory and receipts to research/")
    args = parser.parse_args()
    failed = []
    for month in args.months:
        try:
            root = Path("runs/star-1918")
            collect(month, root)
            if args.export:
                publish_inventory(root / f"1918-{month:02d}" / "summary.json", Path("research"))
        except (OSError, KeyError, ValueError) as error:
            print(month, error, flush=True)
            failed.append(month)
    if failed:
        raise SystemExit(f"Incomplete months {failed}")
