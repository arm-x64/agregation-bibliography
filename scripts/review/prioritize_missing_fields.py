"""Extract records with existing ISBN and missing fields, plus blank displayed credits."""
import json,re,sys
from pathlib import Path
for line in Path(sys.argv[1]).read_text().splitlines():
    m=re.match(r'^\s*1: evidence = "(.*)"\t\(typeid = 3802,',line)
    if not m: continue
    r=json.loads(m[1])
    if r["isbn"] and any(r[f] is None for f in ("year","publisher","authors")):
        print("ISBN",r["book_id"],r["isbn"],r["title"],r["authors"],r["publisher"],r["year"])
    elif r["authors"] is None:
        print("AUTHOR",r["book_id"],r["title"],r["publisher"],r["year"])
