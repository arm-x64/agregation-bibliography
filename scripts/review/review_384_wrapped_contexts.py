"""Group provisional B14 hits and show only small local context for exact citation review."""
import csv,collections,subprocess,re,sys,unicodedata
from pathlib import Path
base=Path(sys.argv[1]);p=Path("logs/metadata/384_wrapped_candidates.tsv")
rows=list(csv.DictReader(p.open(),delimiter="\t"))
q=collections.defaultdict(list)
for r in rows:q[(r["id"],r["file"],int(r["page"]),int(r["line"]),r["match_status"])].append(r)
def clean(s):return " ".join(s.split())
def norm(s):return " ".join(re.findall(r"[a-z0-9]+",unicodedata.normalize("NFKD",s.casefold()).encode("ascii","ignore").decode()))
cache={}
for (i,f,page,line,status),rs in sorted(q.items(),key=lambda x:(int(x[0][0]),x[0][1],x[0][2],x[0][3])):
    key=f,page
    if key not in cache:
        o=subprocess.run(["pdftotext","-layout","-f",str(page),"-l",str(page),str(base/"data/original/pdf"/f),"-"],capture_output=True,text=True,errors="replace")
        assert o.returncode==0
        cache[key]=o.stdout.split("\f")[0].splitlines()
    lines=cache[key];a=rs[0];b=lines[line-1] if line<=len(lines) else "";l=lines[line-2] if line>1 else "";r=lines[line] if line<len(lines) else ""
    qual=";".join(x["kind"]+"="+x["qualifier"] for x in rs)
    # Display only citation-sized text locally; the published candidate ledger stores only extracted metadata.
    print(f'{i} | {f[:30]} {page}:{line} | {a["title"]} | {qual} | {status} | PRE {clean(l)[:170]} | HIT {clean(b)[:170]} | NEXT {clean(r)[:170]}')
print("Grouped",len(q),"hits",len(rows),"IDs",len({r["id"] for r in rows}))
