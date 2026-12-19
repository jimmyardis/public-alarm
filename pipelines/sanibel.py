"""Check the frozen Sanibel issue manifests. Opt into downloading missing public scans."""
import argparse
from contextlib import closing
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sqlite3
from tempfile import NamedTemporaryFile
import time
from urllib.request import urlopen

from pipelines.build_database import ROOT


def checksum(path):
    digest = hashlib.sha256()
    with path.open("rb") as stream:
        for chunk in iter(lambda: stream.read(256 * 1024), b""):
            digest.update(chunk)
    return digest.hexdigest()


def verify(folder, date, url, expected, download=False):
    path = folder / ("san" + date.replace("-", "") + ".pdf")
    if path.exists():
        if checksum(path) != expected:
            raise ValueError("Local digest differs, preserving cached file")
        return "cached"
    if not download:
        raise FileNotFoundError(path)
    for attempt in range(3):
        time.sleep(1.5 * 2**attempt)
        temp = None
        try:
            with urlopen(url, timeout=60) as response, NamedTemporaryFile(dir=folder, delete=False) as out:
                temp = Path(out.name)
                for chunk in iter(lambda: response.read(256 * 1024), b""):
                    if out.tell() + len(chunk) > 64 * 1024**2:
                        raise ValueError("Unexpected scan size")
                    out.write(chunk)
            if checksum(temp) != expected:
                raise ValueError("Remote issue digest changed, review before accepting")
            temp.replace(path)
            return "retrieved"
        except OSError:
            if attempt == 2:
                raise
        finally:
            if temp is not None:
                temp.unlink(missing_ok=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--download", action="store_true")
    args = parser.parse_args()
    folder = ROOT / "runs"
    database = folder / "atlas.sqlite"
    if not database.exists():
        raise SystemExit("Run python -m pipelines.build_database first")
    with closing(sqlite3.connect(database)) as db:
        targets = db.execute("""
            SELECT t.issue_date,g.url,t.digest FROM guide_target t
            JOIN schedule_grid g ON g.id=t.grid_id WHERE t.panel='san-july93' ORDER BY t.issue_date
        """).fetchall()
    if len(targets) != 5:
        raise SystemExit("Incomplete manifest. Rebuild the database.")
    failures = 0
    for date, url, digest in targets:
        try:
            result = verify(folder, date, url.split("#")[0], digest, args.download)
        except (ValueError, OSError) as error:
            result = str(error)
            failures += 1
        receipt = dict(date=date, url=url, expected_sha256=digest, result=result,
                       checked_at=datetime.now(timezone.utc).isoformat())
        with (folder / "sanibel-checks.jsonl").open("a", encoding="utf-8") as log:
            log.write(json.dumps(receipt) + "\n")
        print(date, result)
    return int(bool(failures))


if __name__ == "__main__":
    raise SystemExit(main())
