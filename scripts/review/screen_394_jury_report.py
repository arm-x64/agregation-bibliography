"""Read-only screen of 2004 and 2006 public jury bibliography, not decisions."""
import csv,hashlib,json,re,sys,unicodedata
from pathlib import Path
from difflib import SequenceMatcher
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="bc99dad9cbc9d2b3029ebde81bb13f3703f662149f773bc48360504fa90bec2e"
data=json.loads(raw);books={b["book_id"]:b for b in data["books"]}
q=Path("data/review/date-edition-queue-393.csv")
assert hashlib.sha256(q.read_bytes()).hexdigest()=="1fb1bdbe2fc4324663ef8375aaea0f8b97afb36e8366ab9e720189013db88adf"
def n(s):
    return " ".join(re.sub(r"[^a-z0-9]+"," ",unicodedata.normalize("NFKD",s.lower()).encode("ascii","ignore").decode()).split())
def words(s): return set(n(s).split())
for y in (2004,2006):
    p=Path(sys.argv[2])/f"rapport{y}.txt"
    t=p.read_text()
    pos=t.index("Ouvrages d’enseignement supérieur")
    pages=t[:pos].count("\f")+1
    section=t[pos:]
    chunks=re.split(r"(?m)^(?=SUP\s+)",section)
    for r in chunks[1:]:
        first=r.splitlines()[0]
        if not (m:=re.search(r"\s{2,}((?:19|20)\d{2})\s{2,}(\S.*)$",first)):continue
        pub=m[2]; yr=m[1]
        if n(pub) not in ('dunod','ellipses','masson','vuibert'):continue
        # The title and author are in separate space-delimited columns; continuations are only hints.
        cols=re.split(r"\s{2,}",first[:m.start()].strip())
        if len(cols)<3:continue
        auth=cols[-1]
        title=cols[-2]
        same=[]
        for row in csv.DictReader(q.open()):
            if row["field"]!="publication_year" or row["status"]!="A_REVOIR" or row["isbn"]:continue
            b=books[int(row["book_id"])]
            if not b["authors"] or not b["title"] or (b["publisher"] and n(b["publisher"])!=n(pub)):continue
            if len(words(auth)&words(b["authors"]))==0:continue
            sim=SequenceMatcher(None,n(title),n(b["title"])).ratio()
            if sim>=.40 or words(title)<=words(b["title"]):
                same.append((b["book_id"],b["title"],b["authors"],b["publisher"],round(sim,2)))
        if same: print(y,yr,pub,title,auth,repr(same),sep=" | ")
