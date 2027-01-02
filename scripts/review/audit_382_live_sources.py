#!/usr/bin/env python3
"""Compare public original bibliography metadata with preserved source archives, no book downloads."""
import csv, re, sys, json, hashlib, collections, unicodedata, html, concurrent.futures
from html.parser import HTMLParser
from pathlib import Path
from urllib.parse import urljoin, urlsplit, unquote
from urllib.request import Request, urlopen
from urllib.error import HTTPError, URLError

base=Path(sys.argv[1]); projection=Path(sys.argv[2])
assert hashlib.sha256(projection.read_bytes()).hexdigest()=="5f340df49783653cffe4887862e80f331c1a9df212431613a2dc53dc3269233b"
queue={int(r["book_id"]):r for r in csv.DictReader((base/"data/review/isbn-queue-381.csv").open())}
holds={i:r for i,r in queue.items() if r["status"]=="HOLD_CONCRET"}
assert len(holds)==1528
locs=collections.defaultdict(list)
for i,r in holds.items():
    for ref in r["original_citations"].split("; "):
        name,_,n=ref.rpartition(":")
        if n.isdigit(): locs[name].append((i,int(n),r))
def norm(s):
    return " ".join(re.findall(r"[a-z0-9]+","".join(c for c in unicodedata.normalize("NFKD",html.unescape(unquote(s)).casefold()) if not unicodedata.combining(c))))
def isbn13(s):
    x=re.sub(r"[^0-9Xx]","",s).upper()
    if len(x)==10 and x[:9].isdigit() and sum((10-i)*(10 if c=="X" else int(c)) for i,c in enumerate(x))%11==0:
        t="978"+x[:9]; return t+str((-sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(t)))%10)
    if len(x)==13 and x.isdigit() and x.startswith(("978","979")) and sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(x))%10==0: return x
    return None
def codes(s):
    return {x for m in re.finditer(r"(?<![0-9])(?:97[89](?:[- .]?\d){10}|(?:\d[- .]?){9}[0-9Xx])(?![0-9A-Za-z])",unquote(s)) if (x:=isbn13(m.group()))}
def clean_url(u,url):
    u=urljoin(url,u)
    a=urlsplit(u)
    if a.scheme not in ("https","http"): return ""
    return a.netloc.lower()+a.path.rstrip("/")
class Parser(HTMLParser):
    def __init__(self,url):
        super().__init__(convert_charrefs=True); self.url=url; self.stack=[]; self.records=[]; self.skip=0; self.links=[]
    def handle_starttag(self,t,attrs):
        if t in ("script","style","noscript"): self.skip+=1
        if self.skip: return
        a=dict(attrs)
        if t in ("a","tr","li","p","article","dd","dt","td","div","section","h2","h3","h4"):
            self.stack.append([t,self.getpos()[0],[],[],a.get("href","")])
        for x in self.stack:
            if t=="img" and a.get("alt"): x[2].append(a["alt"])
            if t=="a" and a.get("href"): x[3].append(a["href"])
    def handle_data(self,d):
        if not self.skip and d.strip():
            for x in self.stack: x[2].append(d.strip())
    def handle_endtag(self,t):
        if t in ("script","style","noscript") and self.skip:self.skip-=1;return
        if self.skip:return
        for k in range(len(self.stack)-1,-1,-1):
            if self.stack[k][0]==t:
                for typ,line,parts,links,href in self.stack[k:]:
                    s=" ".join(parts)
                    if len(s)>1600: continue
                    if typ=="a":
                        u=clean_url(href,self.url); self.links.append((line,u,s))
                    if s or links: self.records.append((typ,line,s,links))
                del self.stack[k:];break
def readarch(name,url):
    stem=name[:-4].replace("agreg.skyhost.eu","agreg.skyost.eu")
    for e in (".html",".xhtml"):
        p=base/"data/original/html"/(stem+e)
        if p.exists():
            h=Parser(url);h.feed(p.read_text(errors="replace"));return h
    return None
def fetch(item):
    name,url=item
    try:
        # GET only a public bibliography page, no embedded resources/downloads.
        req=Request(url,headers={"User-Agent":"Bibliography metadata comparison/1.0","Accept":"text/html,application/xhtml+xml"})
        with urlopen(req,timeout=18) as res:
            typ=res.headers.get_content_type()
            if typ not in ("text/html","application/xhtml+xml"):return name,url,"NON_HTML "+typ,None
            b=res.read(8*1024*1024+1)
            if len(b)>8*1024*1024:return name,url,"TOO_LARGE",None
            out=Parser(res.geturl());out.feed(b.decode(res.headers.get_content_charset() or "utf-8",errors="replace"))
            return name,url,"HTTP "+str(res.status),out
    except HTTPError as e:return name,url,"HTTP "+str(e.code),None
    except (URLError,TimeoutError,OSError) as e:return name,url,type(e).__name__,None
# Deliberate classification of all 42 original CSV sources. URLs are exact originals, no alternative endpoint probing.
urls={
"5livres.fr__livres-agregation-mathematiques":"https://5livres.fr/livres-agregation-mathematiques/",
"agreg-maths.fr__livres":"https://agreg-maths.fr/livres",
"agreg.math.univ-toulouse.fr__conseils-bibliographiques":"https://agreg.math.univ-toulouse.fr/conseils-bibliographiques/",
"agreg.math.upmc.fr__optionC2027":"https://agreg.math.upmc.fr/optionC2027.html",
"agreg.skyhost.eu__bibliographie":"https://agreg.skyost.eu/bibliographie/",
"agregmaster.fr__blog__bibliographie-ideale-agregation":"https://www.agregmaster.fr/blog/bibliographie-ideale-agregation",
"agregmaths.free.fr__page=livres":"http://agregmaths.free.fr/?page=livres",
"animathor.fr__blog__bibliographie-mathematique-l3-magistere":"https://animathor.fr/blog/bibliographie-mathematique-l3-magistere",
"antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_devs":"http://antoinebarrier.pages-perso.free.fr/fr/documents/agregation/agreg_devs.html",
"antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_lecons":"http://antoinebarrier.pages-perso.free.fr/fr/documents/agregation/agreg_lecons.html",
"benjamin.dadoun.free.fr__couplages":"http://benjamin.dadoun.free.fr/couplages.html",
"cytech.cyu.fr__acteurs__departement-mathematiques__preparation-a-lagregation-externe-en-mathematiques":"https://cytech.cyu.fr/acteurs/departement-mathematiques/preparation-a-lagregation-externe-en-mathematiques",
"cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681":"https://cyu.libguides.com/c.php?g=673239&p=5093681",
"formations.univ-brest.fr__fr__master-XB_INR9ACG9_INR9AFHK__INR9AICJ":"https://formations.univ-brest.fr/fr/master-XB/INR9ACG9/INR9AFHK/INR9AICJ.html",
"github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references":"https://github.com/Naereen/Bibliographie-agregation-maths-option-info/blob/main/references.md",
"h-k.fr__antoine.barrier":"https://www.h-k.fr/antoine.barrier/",
"imo.universite-paris-saclay.fr__damien.thomine__fr__archives__Enseignement2223__AgregationInterne__InformationsRentree":"https://www.imo.universite-paris-saclay.fr/~damien.thomine/fr/archives/Enseignement2223/AgregationInterne/InformationsRentree.html",
"irems.u-paris.fr__bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges":"https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges/",
"irems.u-paris.fr__bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral":"https://irems.u-paris.fr/bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral/",
"les-livres.net__lagregation-de-mathematiques":"https://les-livres.net/lagregation-de-mathematiques/",
"mdupuy.pages.math.cnrs.fr__agreg-option-B-website":"https://mdupuy.pages.math.cnrs.fr/agreg-option-B-website/",
"megamathsblog.blogspot.com__2018__05__ils-ont-reussi-lagregation-interne-2018":"https://megamathsblog.blogspot.com/2018/05/ils-ont-reussi-lagregation-interne-2018.html",
"nicolas.patrois.free.fr__maths__agregation__index":"http://nicolas.patrois.free.fr/maths/agregation/index.xhtml",
"nthiery.github.io__agregation":"https://nthiery.github.io/agregation/",
"perso.ens-rennes.fr__pierre.le-barbenchon__ref":"https://perso.ens-rennes.fr/pierre.le-barbenchon/ref.html",
"perso.lpsm.paris__~ozindy__Agregation_optionA_2017":"https://perso.lpsm.paris/~ozindy/Agregation_optionA_2017.html",
"riche.perso.math.cnrs.fr__livres":"https://riche.perso.math.cnrs.fr/livres.html",
"sites.google.com__site__lauragaymath__agregation__bibliographie":"https://sites.google.com/site/lauragaymath/agregation/bibliographie",
"sites.google.com__view__newmegamaths__agregation":"https://sites.google.com/view/newmegamaths/agregation",
"www.agregorio.net__biblio.php":"https://www.agregorio.net/biblio.php",
}
# Archived report/handout, historical archive or restricted platform; do not download book texts or probe known blocks.
skips={
"agreg.org__data__uploads__rapports__rapport_2026-online":"archived fixed jury PDF",
"agreg.org__data__uploads__rapports__rapport_2026":"archived fixed jury PDF",
"agregmaths.free.fr__doc__divers__malle-lyon":"archived fixed holding PDF",
"coindesmaths.fr__files__agreg__livre":"fixed PDF",
"imo.universite-paris-saclay.fr__damien.thomine__fr__archives__Enseignement2223__AgregationInterne__InformationsRentree2":"second archived fixed source",
"jill-jenn.net___static__dog":"fixed PDF/book; no download",
"maths.ac-noumea.nc__IMG__pdf__bibliographie-agreg-int-maths":"fixed PDF",
"webusers.imj-prg.fr__jimmy.lamboley__fichiers__Poly-Agreg":"fixed PDF/course; no download",
"www.scribd.com__document__916078441__Bibliographie-Pour-l-Agregation":"restricted platform; preserved citations only",
}
all_names=sorted(p.name for p in (base/"data/csv").glob("*.csv"))
assert len(all_names)==44
assert sum(bool(locs[n]) for n in all_names)==42
for name in all_names:
    stem=name[:-4]
    if stem.startswith("web.archive.org__"):skips[stem]="fixed historical archive, previous audit"
    assert stem in urls or stem in skips,(stem,"unclassified")
# Canonical current occupation: existing projection and queue.
obj=json.loads(projection.read_text())
books=obj if isinstance(obj,list) else obj.get("books",obj.get("catalogue",[]))
if not books: raise ValueError(f"Unknown projection schema: {list(obj)}")
occupied={isbn13(str(r.get("isbn",""))) for r in books if r.get("isbn")}
occupied.discard(None)
def matches(s,rows):
    s=norm(s); ret=[]
    for i,n,r in rows:
        t=norm(r["title"]); a=[norm(x.strip().split()[-1]) for x in r["authors"].split(";") if x.strip()]
        if len(t)>=9 and (s==t or (t in s and any(re.search(r"\b"+re.escape(x)+r"\b",s) for x in a if x))):
            ret.append(i)
    return sorted(set(ret))
out=[];coverage=[];candidate=set()
for name in all_names:
    if name[:-4] in skips:coverage.append([name,len(locs[name]),skips[name[:-4]],0,0,0,0,0])
with concurrent.futures.ThreadPoolExecutor(max_workers=4) as pool:
    jobs=[(name,urls[name[:-4]]) for name in all_names if name[:-4] in urls]
    for name,url,status,live in pool.map(fetch,jobs):
        rows=locs[name]; old=readarch(name,url)
        oldlinks={(u,norm(a)) for _,u,a in old.links} if old else set()
        oldcodes=set()
        if old:
            for _,_,s,links in old.records:oldcodes.update(codes(s+" "+" ".join(links)))
        # Restrict to source-specific IDs. Archived CSV raw codes are prior evidence.
        for folder in ("csv","csv_repaired"):
            p=base/"data"/folder/name
            if p.exists():oldcodes.update(codes(p.read_text(errors="replace")))
        if live is None:
            coverage.append([name,len(rows),status,0,len(oldlinks),0,0,0]);continue
        newlinks=[(line,u,a) for line,u,a in live.links if u and (u,norm(a)) not in oldlinks]
        matched=0; found=0
        for typ,line,s,links in live.records:
            cs=codes(s+" "+" ".join(links))-oldcodes
            if not cs:continue
            ids=matches(s,rows)
            if not ids:continue
            matched+=1
            for code in sorted(cs):
                for i in ids:
                    k=(name,i,code)
                    if k in candidate:continue
                    candidate.add(k);found+=1
                    out.append([name,line,i,"ISBN",code,"occupied" if code in occupied else "unoccupied", ""])
        for line,u,a in newlinks:
            if not (ids:=matches(a+" "+unquote(u),rows)):continue
            for i in ids:
                k=(name,i,u)
                if k in candidate:continue
                candidate.add(k)
                # Record only query-free URLs, no prose.
                out.append([name,line,i,"LINK",u,"new anchor",""])
        coverage.append([name,len(rows),status,len(live.links),len(oldlinks),len(newlinks),matched,found])
with Path("logs/metadata/382_live_sources_coverage.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["source","holds_citations","status","live_anchors","archived_anchors","new_anchors","isbn_contexts","matched_codes"]);w.writerows(sorted(coverage))
with Path("logs/metadata/382_live_sources_candidates.tsv").open("w") as f:
    w=csv.writer(f,delimiter="\t",lineterminator="\n");w.writerow(["source","line","book_id","kind","identifier_or_queryfree_link","status","reserved"]);w.writerows([x[:-1]+["-"] for x in sorted(out)])
print("sources",len(coverage),"holds",len(holds),"references",sum(map(len,locs.values())),"occupied",len(occupied))
print("status",dict(collections.Counter(x[2] for x in coverage)))
print("matches",len(out),"isbn",sum(x[3]=="ISBN" for x in out),"links",sum(x[3]=="LINK" for x in out))
for x in out:print(*x[:-1],sep=" | ")
