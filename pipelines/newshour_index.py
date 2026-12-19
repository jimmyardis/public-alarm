"""Adjudicate indexed AAPB NewsHour date evidence without assuming search coverage."""
from datetime import date
import json
from pathlib import Path
import re

ROOT = Path(__file__).resolve().parents[1]


def classify(row):
    if len(row["catalog"]) != 1 or not row["air_ids"] or len(row["codes"]) > 1:
        raise ValueError("Ambiguous or missing catalog fields")
    day = date.fromisoformat(row["catalog"][0])
    for value in row["air_ids"]:
        if not re.fullmatch(r"[0-9]{8}(?:-[A-Z0-9]+)?", value):
            raise ValueError("Unexpected NH Air Date format")
        date.fromisoformat(value[:4] + "-" + value[4:6] + "-" + value[6:8])
    expected = day.strftime("%Y%m%d")
    if not 1985 <= day.year <= 1999:
        return "outside period"
    if any(v[:8] != expected for v in row["air_ids"]):
        return "date conflict"
    return "matched" if expected in row["air_ids"] else "suffix only"


def load(db):
    frozen = json.loads((ROOT / "data/newshour_index.json").read_bytes())
    retrieved = frozen["retrieved"]
    for query in frozen["queries"]:
        db.execute("INSERT INTO nh_query VALUES (?,?,?,?)",
                   (query["id"], query["query"], query["blocks"], retrieved))
    for row in frozen["records"]:
        key = row["id"]
        if not re.fullmatch("cpb-aacip/507-[a-z0-9]+", key) or not row["hits"]:
            raise ValueError("Invalid NewsHour catalog reference")
        url = "https://americanarchive.org/catalog/" + key.replace("/", "-")
        decision = classify(row)
        day = row["catalog"][0]
        code = next(iter(row["codes"]), None)
        broadcast = None
        if decision == "matched":
            stamp = day.replace("-", "")
            broadcast = "nh-" + stamp
            db.execute("""INSERT INTO broadcast(id,program_id,air_date,date_precision,title,status)
                VALUES (?,'newshour',?,'day','The MacNeil/Lehrer NewsHour','broadcast_confirmed')""",
                       (broadcast,day))
            db.execute("INSERT INTO broadcast_source VALUES (?,?,?,?,?,?,?)", (
                "aapb-" + stamp,broadcast,url,"indexed archive metadata",
                f"{key}, catalog date and NH-{stamp} (NH Air Date) in contributor holdings",
                retrieved,"NewsHour Productions. Metadata and link only."))
        db.execute("INSERT INTO nh_record VALUES (?,?,?,?,?,?)", (key,url,day,code,decision,broadcast))
        db.executemany("INSERT INTO nh_identifier VALUES (?,?)", [(key,"NH-"+i) for i in row["air_ids"]])
        db.executemany("INSERT INTO nh_hit VALUES (?,?,?)", [(q,pos,key) for q,pos in row["hits"]])
    if db.execute("SELECT * FROM nh_violations").fetchone():
        raise ValueError("Invalid NewsHour linkage")
