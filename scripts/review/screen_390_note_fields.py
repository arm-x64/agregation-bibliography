"""Read-only screen: withheld metadata with potentially explicit evidence in existing public notes."""
import csv, hashlib, json, re, sys
from pathlib import Path
from collections import Counter
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="875e3f713118e22130ee84aee37593d8a6def802700210b4e4604a8984a50466"
books={b["book_id"]:b for b in json.loads(raw)["books"]}
queue=Path("data/review/date-edition-queue-389.csv")
assert hashlib.sha256(queue.read_bytes()).hexdigest()=="0d9b6597ffc756b25e9a2ec97b4bb25e7d3db5c147407a61bf0b47f43fe70a0d"
patterns={"edition_label":r"(?i)\b(?:premi[èe]re|seconde|deuxi[èe]me|troisi[èe]me|quatri[èe]me|cinqui[èe]me|first|second|third|fourth|fifth|[1-9][0-9]?(?:re|er|e|ème|st|nd|rd|th))\s*(?:édition|edition|éd\.|ed\.)|(?:fac.simil[ée]|corrig[ée]e? et augment[ée]e?)",
          "publication_year":r"(?<!\d)(?:18|19|20)\d{2}(?!\d)"}
out=Path("logs/metadata/390_note_field_candidates.tsv")
results=[]
for r in csv.DictReader(queue.open()):
    if r["status"]!="A_REVOIR":continue
    i=int(r["book_id"]);b=books[i];f=r["field"]
    if b[f] is not None or not b.get("notes"):continue
    matches=list(re.finditer(patterns[f],b["notes"]))
    if not matches:continue
    results.append((i,f,b["isbn"] or "-",b["title"],b["publication_year"] or "-",b["edition_label"] or "-", "; ".join(dict.fromkeys(m.group() for m in matches)),b["notes"].replace("\n"," | ")))
with out.open("w",newline="",encoding="utf-8") as file:
    w=csv.writer(file,delimiter="\t",lineterminator="\n");w.writerow(("book_id","field","isbn","title","publication_year","edition_label","tokens","existing_public_notes"));w.writerows(results)
print("Candidates",len(results),dict(Counter(r[1] for r in results)), "not decisions; verify exact source, timing, media and edition.")
