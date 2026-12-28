"""Extract review candidates, never apply them automatically."""
import argparse
import json
import re
from collections import Counter
from pathlib import Path

p = argparse.ArgumentParser(description=__doc__)
p.add_argument("audit_log", type=Path)
args = p.parse_args()
counts = Counter()
for line in args.audit_log.read_text().splitlines():
    match = re.match(r'^\s*1: evidence = "(.*)"\t\(typeid = 3802,', line)
    if not match:
        continue
    rec = json.loads(match[1])
    counts["records"] += 1
    for target, keys in {
        "year": ("year", "Année"),
        "isbn": ("ISBN", "isbn"),
        "edition": ("edition", "Édition"),
        "publisher": ("publisher", "Éditeur", "Éditeur (extraction OCR)"),
    }.items():
        if rec[target] is not None:
            continue
        vals = sorted({str(s.get(k)).strip() for s in rec["sources"] for k in keys
                       if s.get(k) is not None and str(s.get(k)).strip()})
        if vals:
            counts[target] += 1
            print(json.dumps({"book_id":rec["book_id"],"title":rec["title"],"authors":rec["authors"],
                              "field":target,"source_values":vals,"sources":rec["sources"]},ensure_ascii=False))
print(json.dumps(dict(counts)), flush=True)
if counts["records"] != 2310:
    raise SystemExit("Unexpected catalogue record count")
