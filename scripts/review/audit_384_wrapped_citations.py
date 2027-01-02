#!/usr/bin/env python3
"""B14: Recover only new explicit publication discriminators from exact local original bibliography PDF citations."""
import collections,csv,hashlib,json,re,subprocess,sys,unicodedata
from pathlib import Path
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="0506b24fc4f41c715b39d0a48e448cd4079515e69355b32ca4a06e1a838327db"
books={b["book_id"]:b for b in json.loads(raw)["books"]}
queue={int(r["book_id"]):r for r in csv.DictReader((base/"data/review/isbn-queue-383.csv").open())}
holds={i:r for i,r in queue.items() if r["status"]=="HOLD_CONCRET"}
assert len(holds)==1526 and all(books[i]["isbn"] is None for i in holds)
def norm(s):return " ".join(re.findall(r"[a-z0-9]+",unicodedata.normalize("NFKD",s.casefold()).encode("ascii","ignore").decode()))
def clean(s):return " ".join(s.split())
pats={
"year":r"(?<!\d)(?:18[0-9]{2}|19[0-9]{2}|20[012][0-9])(?!\d)",
"edition":r"\b(?:[1-9]\d?\s*(?:e|ème|eme|ère|ere|st|nd|rd|th|éme)?\s*(?:éd(?:ition)?\.?|ed(?:ition)?\.?|Auflage)|(?:première|seconde|deuxième|troisième|quatrième|cinquième|first|second|third|fourth|fifth|nouvelle|revised|updated)\s+(?:édition|edition|ed\.?))\b",
"volume":r"\b(?:tome|vol(?:ume)?|part(?:ie)?|livre|band)\.?\s*(?:[1-9]\d*|[IVXL]+)\b",
"publisher":r"\b(?:Elsevier|Academic Press|Addison[- ]Wesley|Springer(?:[- ]Verlag)?|Dover|Cambridge University Press|Oxford University Press|Princeton University Press|American Mathematical Society|AMS|Hermann|Dunod|Vuibert|Ellipses|Masson|Cassini|Calvage (?:et|&) Mounet|H&K|H ?& ?K|De Boeck(?: Supérieur)?|Diderot|Gauthier[- ]Villars|Presses Universitaires de (?:France|Grenoble)|EDP Sciences|Eyrolles|Pearson|Wiley|McGraw[- ]Hill|Prentice[- ]Hall|Birkhäuser|Birkhauser|Kluwer|North[- ]Holland|CRC Press|Chapman (?:and|&) Hall|Bréal|Belin|Hachette|Albin Michel|Fayard|Flammarion|Nathan|Éditions de l'École Polytechnique|Presses de l'ENS|Société Mathématique de France|SMF)\b"
}
pats={k:re.compile(v,re.I) for k,v in pats.items()}
physical=lambda n: ("rapport_2026" in n or "malle-lyon" in n or "bibli.htm--" in n or n.startswith("irems.") or n.startswith("cyu.libguides"))
locs=collections.defaultdict(dict);refs=collections.Counter();rawrows=collections.defaultdict(list);missing=[]
for i,r in holds.items():
    for ref in r["original_citations"].split("; "):
        n,_,row=ref.rpartition(":")
        if not row.isdigit():continue
        stem=n[:-4].replace("agreg.skyhost.eu","agreg.skyost.eu")
        refs[stem]+=1
        if not physical(stem):
            locs[stem][i]=r
            rawrows[stem,i].append((n,int(row)))
def table(p):
    t=p.read_text(encoding="utf-8-sig",errors="replace");h=t.splitlines()[0]
    return list(csv.reader(t.splitlines(keepends=True),delimiter=";" if h.count(";")>h.count(",") else ","))
sources={}
for (stem,i),rs in rawrows.items():
    for n,row in rs:
        for folder in ("csv","csv_repaired"):
            p=base/"data"/folder/n
            if not p.exists():continue
            if p not in sources:sources[p]=table(p)
            t=sources[p]
            if not 0<row<len(t):missing.append((i,n,row));continue
            # Exclude URL from prior text.
            tmp=[re.sub(r"https?://\S+","",x) for x in t[row]]
            yieldkey=(stem,i)
            if yieldkey not in list(rawrows):raise AssertionError(yieldkey)
# Match no protected body beyond local author/title; compare exact original CSV bibliographic fields plus existing reasons.
prior={}
for (stem,i),rs in rawrows.items():
    b=books[i];r=holds[i];v=[r["reason"],b["title"],b["subtitle"],b["publication_year"],b["publisher"],b["edition_label"],b["volume"],b["notes"]]
    for n,row in rs:
        for folder in ("csv","csv_repaired"):
            p=base/"data"/folder/n
            if p not in sources or not 0<row<len(sources[p]):continue
            v+=sources[p][row]
    prior[stem,i]=norm(" ".join(re.sub(r"https?://\S+","",str(x or "")) for x in v))
out=[];coverage=[];seen=set()
for stem,rs in sorted(locs.items()):
    p=base/"data/original/pdf"/(stem+".pdf")
    if not p.exists():coverage.append([stem,len(rs),refs[stem],0,0,"no_archived_pdf"]);continue
    q=subprocess.run(["pdftotext","-layout",str(p),"-"],capture_output=True,text=True,errors="replace")
    if q.returncode:coverage.append([p.name,len(rs),refs[stem],0,0,"extract_failure"]);continue
    pages=q.stdout.split("\f");hitcount=0
    titles=[]
    for i,r in rs.items():
        b=books[i];t=norm(b["title"]);a=[norm(x.strip().split()[-1]) for x in b["authors"].split(";") if x.strip()] if b["authors"] else []
        if len(t)>=9 and a:titles.append((i,t,a))
    for j,page in enumerate(pages,1):
        lines=page.splitlines()
        for k,line in enumerate(lines):
            if not any(p.search(line) for p in pats.values()):continue
            s=clean(line)
            if len(s)>400:continue
            left=clean(lines[k-1]) if k>0 else "";right=clean(lines[k+1]) if k+1<len(lines) else ""
            same=norm(s);ctx=norm(left+" "+s+" "+right)
            for i,t,a in titles:
                if t not in ctx or not any(re.search(r"\b"+re.escape(z)+r"\b",ctx) for z in a if z):continue
                match_quality="title_same_line" if t in same else "adjacent_requires_check"
                # When match is adjacent but qualifier belongs to a different citation, manual reject.
                for kind,rx in pats.items():
                    for hit in rx.finditer(s):
                        val=clean(hit.group());nn=norm(val)
                        if not nn or nn in prior[stem,i]:continue
                        key=(i,stem,kind,nn)
                        if key in seen:continue
                        seen.add(key);hitcount+=1
                        out.append([i,p.name,j,k+1,kind,val,match_quality,books[i]["title"],holds[i]["reason"][:350]])
    coverage.append([p.name,len(rs),refs[stem],len([p for p in pages if p.strip()]),hitcount,"ok" if q.stdout.strip() else "no_text"])
with Path("logs/metadata/384_wrapped_coverage.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["file","linked_holds","source_refs","pages_with_text","novel_text_hits","status"]);w.writerows(coverage)
with Path("logs/metadata/384_wrapped_candidates.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["id","file","page","line","kind","qualifier","match_status","title","prior_reason"]);w.writerows(sorted(out))
print("HOLD",len(holds),"all refs",sum(refs.values()),"nonholding source refs",sum(refs[s] for s in locs),"distinct IDs",len(set().union(*(set(d) for d in locs.values()))))
print("Sources",len(coverage),"status",dict(collections.Counter(x[-1] for x in coverage)),"pages",sum(x[3] for x in coverage),"hits",len(out),"IDs",len({x[0] for x in out}),"CSV unresolved",missing)
for x in sorted(out):print(*x,sep=" | ")
