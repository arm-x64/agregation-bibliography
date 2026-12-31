"""Audit the immutable explorer snapshot and enumerate roadmap headings."""
import hashlib
import json
import sys
from collections import Counter
from pathlib import Path

from roadmap import label, load_cells, short

snapshot = Path(sys.argv[1]).read_bytes()
if hashlib.sha256(snapshot).hexdigest() != "9a7cf4b5d2d6fa17879961af55df73e18b22ad82809d4d7e9019a8cee477688e":
    raise SystemExit("Expected ie/client/catalogue.json at 6adaa7019ec8b4ad77556d0d78abeaba1625221b")
data = json.loads(snapshot)
books = data["books"]
subjects = Counter(b["subject"] for b in books if b["subject"] is not None)
print("checkpoint, books, NULL, blank, distinct populated, singletons:",
      data["version"], len(books), sum(b["subject"] is None for b in books),
      sum(n for s, n in subjects.items() if not s.strip()), len(subjects),
      sum(n == 1 for n in subjects.values()))
for name, count in subjects.most_common():
    print(count, name, sep="\t")
for key, cell in load_cells().items():
    if "swimlane" in cell.get("style", ""):
        print("topic", short(key), label(cell), sep="\t")
linked = {edge[field] for edge in data["dependencies"] for field in ("book_id", "prerequisite_id")}
for b in books:
    if b["book_id"] in linked or b["book_id"] >= 3205 or (not b["subject"] and b["isbn"]):
        print("graph" if b["book_id"] in linked or b["book_id"] >= 3205 else "isbn",
              *(b[k] for k in ("book_id", "title", "authors", "publisher", "publication_year",
                                "edition_label", "volume", "isbn", "subject")), sep="\t")
