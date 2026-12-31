"""Verify the four reviews verbatim and cross-check ISBNs and original pointers."""
import csv
import json
import sys
from pathlib import Path


def rows(name):
    with (Path("data/review") / name).open(encoding="utf-8-sig", newline="") as src:
        return list(csv.DictReader(src, delimiter=";"))


original = rows("ouvrages-candidats-325.csv")
actual = [json.loads(line) for line in sys.stdin]
if actual != rows("editions-329.csv") or len(actual) != 4:
    raise ValueError("CSV and stored evidence differ")
for review in actual:
    row = original[int(review["ligne_325"]) - 1]
    if any(row[k] != review[k] for k in ("repere", "id_drawio", "isbn_13")):
        raise ValueError(review["repere"])
    a, b = row["isbn_10"], row["isbn_13"]
    if (a[:9] != b[3:12] or len(a) != 10 or len(b) != 13
            or sum((10 - i) * (10 if d == "X" else int(d)) for i, d in enumerate(a)) % 11
            or sum(int(d) * (1 + 2 * (i % 2)) for i, d in enumerate(b)) % 10):
        raise ValueError(row["repere"])
print("Four exact CSV rows and four valid ISBN pairs")
