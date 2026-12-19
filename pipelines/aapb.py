"""Harvest public AAPB OAI-MODS metadata, with resumable checksummed receipts.

No transcript, media or descriptions are collected. Catalog dateCreated is not
a transmission date. The API covers only the online reading room.
"""
import argparse
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import re
import time
from urllib.error import HTTPError
from urllib.parse import urlencode
from urllib.request import urlopen
from xml.etree import ElementTree as ET

BASE = "https://americanarchive.org/oai.xml"
ROOT = Path(__file__).resolve().parents[1] / "runs/aapb"
VERSION = 1


def now():
    return datetime.now(timezone.utc).isoformat()


def url(token):
    params = {"verb": "ListRecords"}
    if token is not None:
        params["resumptionToken"] = token
    return BASE + "?" + urlencode(params)


def digest(data):
    return hashlib.sha256(data).hexdigest()


def fields(element, path):
    return list(dict.fromkeys(e.text.strip() for e in element.findall(path) if e.text and e.text.strip()))


def parse(raw):
    if len(raw) > 16_000_000 or b"<!DOCTYPE" in raw.upper():
        raise ValueError("Unexpected size or XML declaration")
    root = ET.fromstring(raw)
    page = root.find("{*}ListRecords")
    if page is None or root.find("{*}error") is not None:
        raise ValueError("Missing ListRecords or OAI error")
    records = page.findall("{*}record")
    if not records:
        raise ValueError("Empty page")
    items, ids = [], []
    for record in records:
        header = record.find("{*}header")
        key = record.findtext("{*}header/{*}identifier")
        if header is None or not key or key in ids:
            raise ValueError("Missing or duplicate record ID")
        ids.append(key)
        if header.get("status") == "deleted":
            continue
        mods = record.find("{*}metadata/{*}mods")
        if mods is None:
            raise ValueError("Missing MODS")
        titles = fields(mods, "{*}titleInfo/{*}title")
        dates = fields(mods, "{*}originInfo/{*}dateCreated")
        hosts = fields(mods, "{*}relatedItem/{*}titleInfo/{*}title")
        if not (any(re.match(r"^(198[5-9]|199[0-9])", d) for d in dates)
                or re.search(r"news\s*hour|macneil|lehrer", " ".join(titles + hosts), re.I)
                or key.startswith(("cpb-aacip_507-", "cpb-aacip-507-"))):
            continue
        items.append(dict(id=key, titles=titles, dates=dates, hosts=hosts,
                          identifiers=fields(mods, "{*}identifier"),
                          institutions=fields(mods, "{*}location/{*}physicalLocation"),
                          types=fields(mods, "{*}typeOfResource")))
    token = (page.findtext("{*}resumptionToken") or "").strip() or None
    return dict(ids=ids, items=items, next=token, response_date=root.findtext("{*}responseDate"))


def serialize(payload):
    return json.dumps(payload, sort_keys=True, separators=(",", ":")).encode()


def save(path, data):
    temp = path.with_suffix(".tmp")
    temp.write_bytes(serialize(dict(payload=data, checksum=digest(serialize(data)))))
    temp.replace(path)


def read(path, token):
    stored = json.loads(path.read_bytes())
    data = stored["payload"]
    if (stored["checksum"] != digest(serialize(data)) or data["url"] != url(token)
            or data["version"] != VERSION):
        raise ValueError(f"Cache integrity or chain mismatch at {path}")
    return data


def fetch(folder, token, stop):
    for attempt in range(4):
        if time.time() + 50 + 3 * 2**attempt >= stop:
            return None
        time.sleep(3 * 2**attempt)
        try:
            with urlopen(url(token), timeout=45) as response:
                raw = response.read(16_000_001)
            return dict(version=VERSION, url=url(token), retrieved=now(),
                        sha256=digest(raw), **parse(raw))
        except (OSError, ValueError, ET.ParseError) as error:
            with (folder / "failures.jsonl").open("a", encoding="utf-8") as out:
                out.write(json.dumps(dict(when=now(), url=url(token), error=str(error),
                                          attempt=attempt+1)) + "\n")
            if (isinstance(error, HTTPError) and error.code in (401,403,404,429)) or attempt == 3:
                raise


def harvest(folder, pages, stop):
    folder.mkdir(parents=True, exist_ok=True)
    token = None
    seen, ids = set(), set()
    count = kept = duplicates = 0
    for n in range(pages):
        if token in seen:
            raise ValueError("OAI token loop")
        seen.add(token)
        path = folder / f"{n:05}.json"
        if path.exists():
            data = read(path, token)
        else:
            data = fetch(folder, token, stop)
            if data is None:
                print("Time limit", n, flush=True)
                return
            if data["next"] in seen and data["next"] is not None:
                raise ValueError("Non-advancing resumption token")
            if ids.issuperset(data["ids"]):
                raise ValueError("Repeated page")
            save(path, data)
        duplicates += len(ids.intersection(data["ids"]))
        ids.update(data["ids"])
        count += len(data["ids"])
        kept += len(data["items"])
        token = data["next"]
        if n < 3 or (n+1) % 10 == 0 or not token or n+1 == pages:
            print(now(), n+1, "pages", count, "records", duplicates, "overlap", kept,
                  "selected", "more" if token else "end", flush=True)
        if not token:
            return


if __name__ == "__main__":
    cli = argparse.ArgumentParser(description=__doc__)
    cli.add_argument("--pages", type=int, default=3, help="Total page limit including cache")
    cli.add_argument("--minutes", type=int, default=10)
    args = cli.parse_args()
    harvest(ROOT, args.pages, time.time() + 60 * args.minutes)
