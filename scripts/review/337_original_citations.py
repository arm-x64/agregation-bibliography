"""Extract the original CSV citation rows for all NULL subjects in the verified 336 projection."""
import csv
import hashlib
import json
import sys
from pathlib import Path
from collections import defaultdict

def original_rows(catalogue):
    sources = defaultdict(list)
    cache = {}
    pending = {b["book_id"] for b in catalogue["books"] if b["subject"] is None}
    for ref in catalogue["sources"]:
        if ref["book_id"] not in pending:
            continue
        filename = ref["source_filename"]
        if filename not in cache:
            with (Path("data/csv") / filename).open(encoding="utf-8-sig", newline="") as file:
                reader = csv.reader(file, delimiter=";" if filename == "agreg.org__data__uploads__rapports__rapport_2026.csv" else ",")
                columns = next(reader)
                cache[filename] = (columns, list(reader))
        columns, rows = cache[filename]
        row = rows[ref["row"] - 1]
        sources[ref["book_id"]].append((filename, ref["row"], dict(zip(columns, row))))
    assert set(sources) == pending
    return sources

def main():
    raw = Path(sys.argv[1]).read_bytes()
    assert hashlib.sha256(raw).hexdigest() == "c67d9e2e65ee8b33b403f65b9607c0c1be544bf91889a6515e2cb27a59df1fc4"
    catalogue = json.loads(raw)
    for book_id, citations in sorted(original_rows(catalogue).items()):
        print(book_id, json.dumps(citations, ensure_ascii=False))
if __name__ == "__main__":
    main()
