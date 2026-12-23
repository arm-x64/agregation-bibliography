"""List dated/edition-specific records for manual authority review."""
import json
import re
import sys
from pathlib import Path
for line in Path(sys.argv[1]).read_text().splitlines():
    m = re.match(r'^\s*1: evidence = "(.*)"\t\(typeid = 3802,',line)
    if not m:
        continue
    r = json.loads(m[1])
    if r["unresolved_authors"]:
        print("AUTHOR",r["book_id"],r["title"],r["unresolved_authors"],r["sources"])
    if not r["isbn"] and r["year"] and r["edition"] and r["publisher"] and r["authors"]:
        print("ISBN",r["book_id"],r["title"],r["authors"],r["publisher"],r["year"],r["edition"],r["volume"],len(r["sources"]))
