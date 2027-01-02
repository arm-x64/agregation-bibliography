"""List missing years of no-ISBN books with a recorded edition label, for next review."""
import csv,json,hashlib,sys
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="bc99dad9cbc9d2b3029ebde81bb13f3703f662149f773bc48360504fa90bec2e"
books={b["book_id"]:b for b in json.loads(raw)["books"]}
q=Path("data/review/date-edition-queue-393.csv")
assert hashlib.sha256(q.read_bytes()).hexdigest()=="1fb1bdbe2fc4324663ef8375aaea0f8b97afb36e8366ab9e720189013db88adf"
for row in csv.DictReader(q.open()):
    if row["field"]!="publication_year" or row["status"]!="A_REVOIR" or row["isbn"]:continue
    b=books[int(row["book_id"])]
    if not b["edition_label"]:continue
    print(b["book_id"], b["title"], b["authors"],b["publisher"],b["volume"],b["edition_label"],row["isbn_hold_reason"],row["citations"],sep=" | ")
