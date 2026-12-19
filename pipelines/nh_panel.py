"""Freeze calendar targets and reconcile dated AAPB metadata, independently of air evidence."""
import argparse
import csv
from datetime import date, timedelta
import hashlib
import json
from pathlib import Path
import re

from pipelines import aapb

ROOT = Path(__file__).resolve().parents[1]
SEED = "atlas-newshour-week-v1"
TITLES = {"The MacNeil/Lehrer NewsHour", "The NewsHour with Jim Lehrer"}


def rank(day):
    return hashlib.sha256(f"{SEED}|{day}".encode()).hexdigest()


def draw():
    for year in range(1985, 2000):
        for quarter in range(1, 5):
            days = [[] for _ in range(5)]
            d = date(year, 3 * quarter - 2, 1)
            while d.year == year and d.month <= quarter * 3:
                if d.weekday() < 5:
                    days[d.weekday()].append(d.isoformat())
                d += timedelta(days=1)
            for weekday, options in enumerate(days):
                yield (year, quarter, weekday, len(options), min(options, key=rank))


def candidate(item):
    if "NewsHour Productions" not in item["institutions"]:
        return False
    if not TITLES.intersection(item["titles"] + item["hosts"]):
        return False
    return any(re.match("^(198[5-9]|199[0-9])", d) for d in item["dates"])


def normalize(identifier):
    if not re.fullmatch(r"cpb-aacip[-_/][a-zA-Z0-9-]+", identifier):
        raise ValueError(f"Unrecognized archive ID {identifier}")
    return "cpb-aacip/" + identifier[10:]


def snapshot(folder, pages):
    if pages < 1:
        raise ValueError("Need at least one page")
    result = {"pages": [], "records": [], "repeated": 0}
    token = None
    seen = set()
    selected = {}
    for n in range(pages):
        page = aapb.read(folder / f"{n:05}.json", token)
        result["pages"].append(dict(page=n, url=page["url"], retrieved=page["retrieved"],
                                    sha256=page["sha256"], size=len(page["ids"]), next=page["next"]))
        result["repeated"] += len(seen.intersection(page["ids"]))
        seen.update(page["ids"])
        for item in page["items"]:
            if not candidate(item):
                continue
            key = normalize(item["id"])
            uri = "http://americanarchive.org/catalog/" + key.replace("/", "-")
            if not any(link.replace("https://", "http://") == uri for link in item["identifiers"]):
                raise ValueError("Identifier and URL differ: " + key)
            if len(item["dates"]) != 1 or len(item["titles"]) != 1:
                raise ValueError("Review multi-field record " + key)
            created = item["dates"][0]
            date.fromisoformat(created)
            title = item["titles"][0]
            series = TITLES.intersection(item["titles"] + item["hosts"])
            if len(series) != 1:
                raise ValueError("Ambiguous series " + key)
            entry = dict(archive_id=key, created=created, title=title, series=series.pop())
            if key in selected and selected[key] != entry:
                raise ValueError("Conflicting record versions " + key)
            if key not in selected:
                result["records"].append(dict(**entry,page=n))
                selected[key] = entry
        token = page["next"]
        if token is None and n+1 < pages:
            raise ValueError("Requested pages beyond end of feed")
    return result


def load(db):
    with (ROOT / "data/nh_weekdays.csv").open(encoding="utf-8",newline="") as f:
        rows = [tuple(r) for r in list(csv.reader(f))[1:]]
    if rows != [tuple(map(str,r)) for r in draw()]:
        raise ValueError("Calendar drift")
    db.executemany("INSERT INTO nh_weekday VALUES (?,?,?,?,?)", rows)
    data = json.loads((ROOT / "data/nh_mods.json").read_bytes())
    token = None
    for n,p in enumerate(data["pages"]):
        if p["page"] != n or p["url"] != aapb.url(token) or (n and token is None):
            raise ValueError("Discontinuous archive feed")
        token = p["next"]
    db.executemany("""INSERT INTO nh_mods_page VALUES
        (:page,:url,:retrieved,:sha256,:size,:next)""", data["pages"])
    db.executemany("""INSERT INTO nh_mods_record VALUES
        (:archive_id,:created,:title,:series,:page)""", data["records"])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--pages", type=int, required=True, help="Verified cached prefix length")
    args = parser.parse_args()
    data = snapshot(aapb.ROOT,args.pages)
    (ROOT / "runs/nh_mods.json").write_text(json.dumps(data,indent=2)+"\n",encoding="utf-8")
    print(args.pages, "pages", len(data["records"]), "series records", data["repeated"], "repeated IDs")
