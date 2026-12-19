"""Audit searchable American Stories articles for the January 1918 Evening Star pilot."""
import csv
import json
import re
import time
from collections import defaultdict
from pathlib import Path
from urllib.parse import urlencode
from urllib.request import urlopen

CACHE = Path("runs/american-stories-1918-01")
WHERE = """"date">='1918-01-01' AND "date"<='1918-01-31' AND "newspaper_name"='Evening star.'"""
TERM = re.compile(r"\binfluenza\b", re.I)


def fetch(offset):
    path = CACHE / f"{offset}.json"
    if not path.exists():
        params = dict(dataset="biglam/AmericanStories-parquet", config="1918", split="train",
                      where=WHERE, length=100, offset=offset)
        for attempt in range(4):
            try:
                with urlopen("https://datasets-server.huggingface.co/filter?" + urlencode(params), timeout=60) as response:
                    raw = response.read()
                data = json.loads(raw)
                if data["partial"] or not data["rows"]:
                    raise ValueError("Incomplete dataset response")
                path.with_suffix(".tmp").write_bytes(raw)
                path.with_suffix(".tmp").replace(path)
                break
            except OSError:
                if attempt == 3:
                    raise
                time.sleep(2 ** (attempt + 1))
    return json.loads(path.read_bytes())


def main():
    CACHE.mkdir(parents=True, exist_ok=True)
    total = fetch(0)["num_rows_total"]
    pages = defaultdict(list)
    seen = set()
    scanned = 0
    for offset in range(0, total, 100):
        data = fetch(offset)
        if data["num_rows_total"] != total or len(data["rows"]) != min(100, total-offset):
            raise ValueError("Dataset changed during collection")
        for record in data["rows"]:
            row = record["row"]
            scanned += 1
            article = row["article_id"]
            if "_sn83045462_" not in article:
                continue
            if article in seen or record["truncated_cells"] or not row["date"].startswith("1918-01-"):
                raise ValueError(f"Invalid record {article}")
            seen.add(article)
            scan = article.split("_sn83045462_", 1)[1]
            key = row["date"], row["edition"], scan, row["page"]
            hits = pages[key]
            if TERM.search(" ".join(row[k] or "" for k in ("headline", "byline", "article"))):
                hits.append(article)
    target = Path("research/evening-star-1918-01-transcribed-pages.csv")
    with target.open("w", newline="", encoding="utf-8") as output:
        writer = csv.writer(output)
        writer.writerow(["date", "edition", "scan_id", "dataset_page", "influenza_article_ids"])
        for key, hits in sorted(pages.items()):
            writer.writerow([*key, "|".join(sorted(hits))])
    print(scanned, "rows;", len(seen), "title articles;", len(pages), "represented pages;",
          sum(bool(h) for h in pages.values()), "pages containing influenza")


if __name__ == "__main__":
    main()
