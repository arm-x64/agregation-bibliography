#!/usr/bin/env python3
"""B13 supplementary scan of every stored bibliography PDF: exact-title + author in local line context, specific qualifiers."""
import collections,csv,hashlib,json,re,subprocess,sys,unicodedata
from pathlib import Path
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70"
books={b["book_id"]:b for b in json.loads(raw)["books"]}
holds={int(r["book_id"]):r for r in csv.DictReader((base/"data/review/isbn-queue-382.csv").open()) if r["status"]=="HOLD_CONCRET"}
assert len(holds)==1527
def norm(s):return " ".join(re.findall(r"[a-z0-9]+",unicodedata.normalize("NFKD",s.casefold()).encode("ascii","ignore").decode()))
def clean(s):return " ".join(s.split())
pats={
"extent":r"(?<!\d)(?:(?:[ivxlcdm]{1,6}\s*[-+,]\s*)?\d{2,4}\s*(?:p(?:p)?\.|pages?|seites?))(?!\w)",
"counted_content":r"\b\d{2,4}\s+(?:énoncés|enonces|exercices?|problèmes?|problemes?|questions?|thèmes?|themes?|développements?|developpements?|solutions?|figures?|exercises?|problems?|examples?|theorems?|counterexamples?)(?:\s+(?:corrigés?|commentés?|détaillés?))?\b",
"series":r"\b(?:Graduate Texts in Mathematics|Undergraduate Texts in Mathematics|Lecture Notes in Mathematics|Lecture Notes in Computer Science|Cambridge Studies in Advanced Mathematics|Springer Tracts|Encyclopaedia of Mathematical Sciences|collection\s+[A-Za-zÀ-ÿ0-9][A-Za-zÀ-ÿ0-9 .’'/-]{0,40}|mathématiques concrètes|Sciences Sup|mathématiques à l'université|enseignement des mathématiques)\b",
"edition_qualifier":r"\b(?:édition|edition|ed\.|réédition|reedition|tirage|reprint|impression|printing|Auflage)\s+(?:revue|révisée|revisée|corrigée|augmentée|nouvelle|abrégée|complétée|actualisée|refondue|revised|corrected|enlarged|updated|special|international|student|abridged|unabridged|facsimile|[ivxlcdm]{1,5})\b|\b(?:[IVXLCDM]{1,5}|[1-9]\d?)(?:è?me|e|st|nd|rd|th)?\s*(?:tirage|impression|printing)\b",
"binding":r"\b(?:broché|relié|cartonné|édition de poche|paperback|hardback|hardcover|softcover|trade paperback|international student edition|version électronique|édition numérique|e-book|ebook|CD-ROM|fac-similé|facsimile|looseleaf)\b",
"translation":r"\b(?:traduit(?:e)? par|traduct(?:ion|eur|rice)\s+(?:de|par|du|française|anglaise)|translated (?:by|from)|english translation|french translation|version (?:française|anglaise)|édition (?:française|anglaise))\b",
"numbered_series":r"\b(?:GTM|UTM|LNM|LNCS|LMS|CSAM|n[°ºo]\.?|number|numéro|numero|série|series)\s*\d{1,4}\b"}
pats={k:re.compile(v,re.I) for k,v in pats.items()}
refs=collections.defaultdict(dict)
for i,r in holds.items():
    for ref in r["original_citations"].split("; "):
        n,_,row=ref.rpartition(":")
        if not row.isdigit():continue
        refs[n[:-4].replace("agreg.skyhost.eu","agreg.skyost.eu")][i]=r
out=[];coverage=[];seen=set()
for stem,rs in sorted(refs.items()):
    p=base/"data/original/pdf"/(stem+".pdf")
    if not p.exists():continue
    q=subprocess.run(["pdftotext","-layout",str(p),"-"],capture_output=True,text=True,errors="replace")
    if q.returncode:coverage.append([p.name,len(rs),0,0,"extract_failure"]);continue
    pages=q.stdout.split("\f");hitcount=0
    titles=[]
    for i,r in rs.items():
        b=books[i];t=norm(b["title"]);a=[norm(x.strip().split()[-1]) for x in b["authors"].split(";") if x.strip()] if b["authors"] else []
        if len(t)>=12 and a:titles.append((i,t,a))
    for j,page in enumerate(pages,1):
        lines=page.splitlines()
        for k,line in enumerate(lines):
            # Qualifier must appear on same line, or immediately next line if title spans lines. Adjacent lines are not sufficient acceptance evidence.
            if not any(p.search(line) for p in pats.values()):continue
            s=clean(line)
            if len(s)>400:continue
            left=clean(lines[k-1]) if k>0 else "";right=clean(lines[k+1]) if k+1<len(lines) else ""
            for i,t,a in titles:
                same=norm(s);ctx=norm(left+" "+s+" "+right)
                if t not in ctx or not any(re.search(r"\b"+re.escape(z)+r"\b",ctx) for z in a if z):continue
                match_quality="title_same_line" if t in same else "adjacent_requires_check"
                b=books[i];r=holds[i];prev=norm(" ".join(str(x or "") for x in [r["reason"],b["title"],b["subtitle"],b["publisher"],b["edition_label"],b["volume"],b["notes"]]))
                for kind,rx in pats.items():
                    for hit in rx.finditer(s):
                        val=clean(hit.group())
                        if not val:continue
                        key=(i,stem,kind,norm(val))
                        if key in seen:continue
                        seen.add(key);hitcount+=1
                        out.append([i,p.name,j,k+1,kind,val,match_quality,"previously_recorded" if norm(val) in prev else "potential_new",r["reason"][:350]])
    coverage.append([p.name,len(rs),len([p for p in pages if p.strip()]),hitcount,"ok" if q.stdout.strip() else "no_text"])
with Path("logs/metadata/383_pdf_qualifier_coverage.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["file","linked_holds","pages_with_text","qualifier_hits","status"]);w.writerows(coverage)
with Path("logs/metadata/383_pdf_qualifiers.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["id","file","page","line","kind","qualifier","match_status","discriminator_status","prior_reason"]);w.writerows(sorted(out))
print("PDFs",len(coverage),"status",dict(collections.Counter(x[-1] for x in coverage)),"pages",sum(x[2] for x in coverage),"hits",len(out),"IDs",len({x[0] for x in out}))
print("potential new",len([x for x in out if x[7]=="potential_new"]))
for x in sorted(out):
    if x[7]=="potential_new":print(*x,sep=" | ")
