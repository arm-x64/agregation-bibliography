"""Validate the proposed book ID mapping offline."""
import csv
from pathlib import Path

path = Path(__file__).resolve().parents[2] / "data/review/duplicate_merges.csv"
with path.open(encoding="utf-8-sig", newline="") as stream:
    rows = list(csv.DictReader(stream))
survivors = {int(row["survivor_id"]) for row in rows}
duplicates = {int(row["duplicate_id"]) for row in rows}
print(f"{len(rows)} pairs, {len(survivors)} survivors, {len(duplicates)} distinct duplicates")
if not rows or len(duplicates) != len(rows) or survivors & duplicates:
    raise SystemExit("Empty plan, repeated duplicate, or overlapping ID roles")
