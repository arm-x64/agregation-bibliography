"""Verify the decisions in the CSV against the explorer snapshot and Draw.io."""
import csv
import hashlib
import json
import sys
from pathlib import Path

from roadmap import load_cells, full, label

data = json.loads(Path(sys.argv[1]).read_bytes())
books = {b["book_id"]: b for b in data["books"]}
linked = {edge[field] for edge in data["dependencies"] for field in ("book_id", "prerequisite_id")}
linked.update(range(3205, 3211))
missing = {key for key in linked if books[key]["subject"] is None}
cells = load_cells()
with open("data/review/domaines-328.csv", encoding="utf-8", newline="") as stream:
    rows = list(csv.DictReader(stream))
if len(rows) != 13 or [int(row["book_id"]) for row in rows] != sorted(missing):
    raise SystemExit("Expected exactly the missing subjects of the 327 graph")
for row in rows:
    key = int(row["book_id"])
    book = books[key]
    for field in ("title", "authors", "publisher", "publication_year", "edition_label", "isbn"):
        if row[field] != str(book[field] or ""):
            raise SystemExit(f"{key}: mismatch in {field}")
    isbn = row["isbn"]
    if isbn and (len(isbn) != 13 or sum(int(c) * (1 + 2 * (i % 2))
                                       for i, c in enumerate(isbn)) % 10):
        raise SystemExit(f"{key}: ISBN")
    if row["old_subject"] or not row["subject"].strip() or row["confidence"] != "forte":
        raise SystemExit(f"{key}: unreviewed subject")
    topic = full(row["topic"])
    if "swimlane" not in cells[topic].get("style", ""):
        raise SystemExit(f"{key}: topic")
    node = row["work_node"]
    if node and cells[full(node)].get("parent") != topic:
        raise SystemExit(f"{key}: work node")
    print(key, row["subject"], label(cells[topic]), label(cells[full(node)]) if node else "–")
# Same canonical UTF-8 input as 328_subjects.inc. No embedded control characters.
if any(any(ord(c) < 32 for c in value) for row in rows for value in row.values()):
    raise SystemExit("Control character in CSV")
payload = "\n".join("\t".join(row.values()) for row in rows)
print("CSV content SHA-256", hashlib.sha256(payload.encode()).hexdigest())
