"""Screen prior ISBN hold explanations for exact single-year hints; not decisions."""
import csv,json,hashlib,sys,re
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="a840591faa62190f3e1e040441a8e5b891c5419a583d9d1482d036ed556cdf91"
books={b["book_id"]:b for b in json.loads(raw)["books"]}
old=Path("data/review/date-edition-queue-392.csv"); assert hashlib.sha256(old.read_bytes()).hexdigest()=="8a95110a996aac3f35491acde9e26c62b67f9c36b2f96a6c49685371c9d38c72"
for r in csv.DictReader(old.open()):
    if r["field"]!="publication_year" or r["status"]!="A_REVOIR" or r["isbn"] or not r["publisher"]:continue
    ys=set(re.findall(r"(?<!\d)(?:18|19|20)\d\d(?!\d)",r["isbn_hold_reason"]))
    if len(ys)!=1:continue
    if not r["title"] or not r["authors"]:continue
    b=books[int(r["book_id"])]
    print(r["book_id"],*ys,r["title"],r["authors"],r["publisher"],b["edition_label"],r["isbn_hold_reason"],r["citations"],sep=" | ")
