"""List unresolved fields with one sole citation to the 2005 bibliography."""
import csv, hashlib, sys, json
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="7acd109fcbcbed78fd52fc379322a10141fc40b1f1f8fa2ffd3049d788ae3cdf"
data=json.loads(raw)
books={b["book_id"]:b for b in data["books"]}
for row in csv.DictReader(Path("data/review/date-edition-queue-391.csv").open()):
    if row["status"]=="A_REVOIR" and not row["isbn"] and row["citations"].startswith("www.scribd.com__document__916078441__Bibliographie-Pour-l-Agregation.csv:") and ";" not in row["citations"]:
        if row["field"]=="publication_year":
            b=books[int(row["book_id"])]
            print(row["book_id"], b["title"], b["authors"],b["publisher"],b["edition_label"],row["isbn_hold_reason"],row["citations"],sep=" | ")
