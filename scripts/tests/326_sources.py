"""Compare every imported field, including the three editorial and three project URLs."""
import csv
import json
import sys
from pathlib import Path

with Path("data/review/ouvrages-candidats-325.csv").open(encoding="utf-8-sig", newline="") as src:
    expected = [r for r in csv.DictReader(src, delimiter=";") if r["confiance_oeuvre"] == "Forte"]
actual = [json.loads(line) for line in sys.stdin]
if actual != expected or len(actual) != 6:
    raise ValueError("CSV and stored evidence differ")
for row in actual:
    a, b = row["isbn_10"], row["isbn_13"]
    if (a[:9] != b[3:12] or len(a) != 10 or len(b) != 13
            or sum((10 - i) * (10 if d == "X" else int(d)) for i, d in enumerate(a)) % 11
            or sum(int(d) * (1 + 2 * (i % 2)) for i, d in enumerate(b)) % 10):
        raise ValueError(row["repere"])
print("Six exact CSV rows and six valid ISBN pairs")
