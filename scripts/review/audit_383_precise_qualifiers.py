#!/usr/bin/env python3
"""B13: source-specific extent, series, numbering, edition/binding qualifiers beyond B8."""
import collections,csv,hashlib,json,re,sys,unicodedata
from pathlib import Path
base=Path(sys.argv[1]); raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70"
books={b["book_id"]:b for b in json.loads(raw)["books"]}
queue={int(r["book_id"]):r for r in csv.DictReader((base/"data/review/isbn-queue-382.csv").open())}
holds={i:r for i,r in queue.items() if r["status"]=="HOLD_CONCRET"}
assert len(holds)==1527 and all(books[i]["isbn"] is None for i in holds)
def norm(s):return " ".join(re.findall(r"[a-z0-9]+",unicodedata.normalize("NFKD",s.casefold()).encode("ascii","ignore").decode()))
def clean(s):return " ".join(s.split())
pats={
"extent":r"(?<!\d)(?:(?:[ivxlcdm]{1,6}\s*[-+,]\s*)?\d{2,4}\s*(?:p(?:p)?\.|pages?|seites?))(?!\w)",
"counted_content":r"\b\d{2,4}\s+(?:(?:énoncés|enonces|exercices?|problèmes?|problemes?|questions?|thèmes?|themes?|développements?|developpements?|solutions?|figures?|exercises?|problems?|examples?|theorems?|counterexamples?))(?:\s+(?:corrigés?|commentés?|détaillés?|avec solutions))?\b",
"series":r"\b(?:collection|coll\.|series|série|serie|tome de la collection|graduate texts in mathematics|undergraduate texts in mathematics|lecture notes in mathematics|cambridge studies in advanced mathematics|springer tracts|encyclopaedia of mathematical sciences|mathématiques concrètes|sciences sup|mathématiques à l'université|enseignement des mathématiques)\s*(?:[:：–-]\s*)?(?:[A-Za-zÀ-ÿ0-9][A-Za-zÀ-ÿ0-9 .’'/-]{0,80})?",
"edition_qualifier":r"\b(?:édition|edition|ed\.|réédition|reedition|tirage|reprint|impression|printing|Auflage)\s+(?:revue|révisée|revisée|corrigée|augmentée|nouvelle|abrégée|complétée|actualisée|refondue|revised|corrected|enlarged|updated|special|international|student|abridged|unabridged|facsimile|[ivxlcdm]{1,5})\b|\b(?:[IVXLCDM]{1,5}|[1-9]\d?)(?:è?me|e|st|nd|rd|th)?\s*(?:tirage|impression|printing)\b",
"binding":r"\b(?:broché|relié|cartonné|poche|grand format|paperback|hardback|hardcover|softcover|trade paperback|international student edition|version électronique|édition numérique|édition de poche|e-book|ebook|CD-ROM|fac-similé|facsimile|feuillets mobiles|looseleaf)\b",
"translation":r"\b(?:traduit(?:e)? par|traduct(?:ion|eur|rice)\s+(?:de|par|du|française|anglaise)|translated (?:by|from)|english translation|french translation|version (?:française|anglaise)|édition (?:française|anglaise))\b",
"numbered_series":r"\b(?:GTM|UTM|LNM|LNCS|LMS|CSAM|n[°ºo]\.?|number|numéro|numero|série|series)\s*\d{1,4}\b",
"programme":r"\b(?:MPSI|MP\*|PCSI|PSI\*|PTSI|MPI\*|MPII|BCPST|MP2I|DEUG|Licence\s*[123]|Master\s*[12]|L[123]|M[12])\b"
}
pats={k:re.compile(v,re.I) for k,v in pats.items()}
refs=collections.defaultdict(list);missing=[];out=[];coverage=collections.Counter();flagids=collections.defaultdict(set);novelids=collections.defaultdict(set)
for i,r in holds.items():
    for ref in r["original_citations"].split("; "):
        name,_,n=ref.rpartition(":")
        if n.isdigit():refs[name].append((i,int(n)))
        elif ref:missing.append((i,ref,"invalid ref"))
# Preserve exact citation CSV logical row numbering. Sniff separator from header, including BOM and semicolon OCR sources.
def table(p):
    text=p.read_text(encoding="utf-8-sig",errors="replace")
    first=text.splitlines()[0]
    sep=";" if first.count(";")>first.count(",") else ","
    return list(csv.reader(text.splitlines(keepends=True),delimiter=sep)),sep
for name,rows in sorted(refs.items()):
    for layer in ("csv","csv_repaired"):
        p=base/"data"/layer/name
        if not p.exists():continue
        t,sep=table(p);header=[norm(x) for x in t[0]]
        for i,n in rows:
            if not 0<n<len(t):missing.append((i,layer+"/"+name+":"+str(n),"invalid row"));continue
            r=holds[i];b=books[i];row=t[n]
            # Read raw source title, edition, comments and OCR transcriptions; skip identifiers, URLs, subject, stock, lesson and author columns.
            parts=[]
            for j,s in enumerate(row):
                key=header[j] if j<len(header) else "extra"
                if key in {"isbn","ean","source","source url","url","link","reference key","subject","lessons","author","authors","auteurs","cote","nombre s d exemplaires","copies","source id","id"}:continue
                s=re.sub(r"https?://\S+","",s)
                if s.strip():parts.append((key,clean(s)))
            coverage[layer]+=1
            prev=" | ".join(str(x or "") for x in [r["reason"],b["title"],b["subtitle"],b["edition_label"],b["volume"],b["language"],b["notes"]])
            prevnorm=norm(prev)
            for key,s in parts:
                for kind,pat in pats.items():
                    for hit in pat.finditer(s):
                        val=clean(hit.group());nn=norm(val)
                        flagids[kind].add(i)
                        new=nn not in prevnorm
                        if new:novelids[kind].add(i)
                        out.append((i,layer,name,n,key,kind,val,"candidate_new_text" if new else "already_in_title_or_reason",b["title"],r["reason"][:400]))
out=list(dict.fromkeys(out))
with Path("logs/metadata/383_qualifiers.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["id","layer","file","row","field","qualifier","hit","screen","title","prior_reason"]);w.writerows(sorted(out))
print("HOLD",len(holds),"references",sum(map(len,refs.values())),"files",len(refs),"coverage",dict(coverage),"missing",missing)
print("flag IDs",sorted((k,len(v)) for k,v in flagids.items()))
print("novel-text IDs",sorted((k,len(v)) for k,v in novelids.items()))
print("priority",sorted(collections.Counter(r["priority"] for r in holds.values()).items()))
print("flagged rows",len(out),"IDs",len({x[0] for x in out}),"with novel text",len({x[0] for x in out if x[7]=="candidate_new_text"}))
for x in sorted(out):
    if x[7]=="candidate_new_text" and x[5]!="programme":print(*x,sep=" | ")
