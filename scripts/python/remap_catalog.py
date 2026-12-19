"""Map saved proposals to a fresh catalog by unique descriptive fields."""
import csv
import os
from collections import defaultdict
import psycopg
from find_duplicate_books import normalise, normalise_isbn

index = defaultdict(list)
with psycopg.connect(os.environ["DATABASE_URL"]) as db:
    for i, t, v, a, p, y, e, isbn in db.execute(
        "SELECT book_id,title,volume,authors,publisher,publication_year,edition_label,isbn FROM book"
    ):
        index[(t, normalise(v), a or "", p or "", str(y or ""), e or "", normalise_isbn(isbn))].append(i)

with open("data/review/duplicate_merges.csv", encoding="utf8", newline="") as src:
    rows = list(csv.DictReader(src))
mapping = {}
candidates = defaultdict(set)
for row in rows:
    for side in ("survivor_", "duplicate_"):
        key = tuple(row[side + f] for f in "title volume authors publisher year edition isbn".split())
        ids = index[key]
        old = row[side + "id"]
        candidates[tuple(ids)].add(old)
        mapping[old] = int(old) if int(old) in ids else (ids[0] if len(ids) == 1 else None)
for ids, old_ids in candidates.items():
    if len(ids) == len(old_ids):
        fixed = {int(k) for k in old_ids} & set(ids)
        for k, i in zip(sorted({int(k) for k in old_ids} - fixed), sorted(set(ids) - fixed)):
            mapping[str(k)] = i
for ids, old_ids in candidates.items():
    if any(mapping[k] is None for k in old_ids):
        print("Review IDs", ids, old_ids)
from collections import Counter
counts = Counter(mapping.values())
print("Identical IDs:", sum(int(k) == v for k,v in mapping.items()))
print("Unmatched or ambiguous IDs:", counts[None])
with open("tmp/catalog/mapped.csv", "w", encoding="utf8", newline="") as dst:
    writer = csv.DictWriter(dst, fieldnames=rows[0].keys())
    writer.writeheader()
    total = 0
    for row in rows:
        s, d = mapping[row["survivor_id"]], mapping[row["duplicate_id"]]
        if s and d and counts[s] == counts[d] == 1:
            writer.writerow(dict(row, survivor_id=s, duplicate_id=d))
            total += 1
print("Mapped pairs:", total)
