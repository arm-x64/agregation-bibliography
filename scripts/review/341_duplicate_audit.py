#!/usr/bin/env python3
"""Read-only screening of exact normalized title/author keys and ISBNs; never merges."""
import csv, hashlib, json, re, sys, unicodedata
from collections import Counter, defaultdict
from itertools import combinations
from pathlib import Path
src, out = map(Path, sys.argv[1:3])
raw = src.read_bytes()
assert hashlib.sha256(raw).hexdigest() == "5bb40ba9b4623329cfcd48c8b55936951293403d418c8fb34c4e9216f09fb368"
d = json.loads(raw)
assert d["version"] == 340 and len(d["books"]) == 2320
assert len(d["dependencies"]) == 107 and len(d["sources"]) == 3221

def norm(s):
    return "".join(c for c in unicodedata.normalize("NFKD", (s or "").casefold()) if c.isalnum())

def isbn(s):
    k = re.sub(r"[^0-9X]", "", (s or "").upper())
    return "978" + k[:9] if len(k)==10 else k[:12] if len(k)==13 else ""

# Explicit prior decisions from the final deduplication register, never reconsider automatically.
held = {tuple(sorted(p)) for p in [(450,962),(559,972),(560,971),(651,981),(676,3204),(938,997),(994,1021),(672,3022),(1084,1634)]}
books = {b["book_id"]:b for b in d["books"]}
refs = defaultdict(list)
for s in d["sources"]:
    refs[s["book_id"]].append(f'{s["source_filename"]}:{s["row"]}')
by_key = defaultdict(list)
by_isbn = defaultdict(list)
for i,b in books.items():
    if norm(b["title"]) and norm(b["authors"]):
        by_key[norm(b["title"]),norm(b["authors"])].append(i)
    if isbn(b["isbn"]):
        by_isbn[isbn(b["isbn"])].append(i)
pairs = defaultdict(set)
for by,reason in [(by_key,"titre+auteurs normalisés"),(by_isbn,"ISBN-10/13 équivalent")]:
    for ids in by.values():
        for p in combinations(sorted(ids),2):
            pairs[p].add(reason)
for p in held:
    if all(i in books for i in p):
        pairs[p].add("décision historique")
counts=Counter()
columns=["a_id","b_id","reason","status","a_title","b_title","a_authors","b_authors","a_publisher","b_publisher","a_year","b_year","a_edition","b_edition","a_volume","b_volume","a_isbn","b_isbn","a_sources","b_sources"]
with out.open("w",encoding="utf-8",newline="") as f:
    w=csv.writer(f,lineterminator="\n"); w.writerow(columns)
    for (a,b),reason in sorted(pairs.items()):
        x,y=books[a],books[b]
        discord=[field for field in ("volume","publication_year","edition_label") if x[field] and y[field] and norm(str(x[field]))!=norm(str(y[field]))]
        if (a,b) in held:
            status="maintien historique"
        elif discord:
            status="champs distincts : "+", ".join(discord)
        elif x["isbn"] and y["isbn"] and isbn(x["isbn"])!=isbn(y["isbn"]):
            status="ISBN différents"
        else:
            status="à expertiser (aucune fusion)"
        counts[status]+=1
        w.writerow([a,b,"; ".join(sorted(reason)),status,x["title"],y["title"],x["authors"],y["authors"],x["publisher"],y["publisher"],x["publication_year"],y["publication_year"],x["edition_label"],y["edition_label"],x["volume"],y["volume"],x["isbn"],y["isbn"],"; ".join(refs[a]),"; ".join(refs[b])])
print("paires:",len(pairs),"groupes exacts titre+auteurs:",sum(len(v)>1 for v in by_key.values()),"groupes ISBN équivalents:",sum(len(v)>1 for v in by_isbn.values()))
for k,n in counts.most_common(): print(n,k)
# Separate look-up list: dated, no ISBN, source from old physical jury inventory or oral list.
print("Candidats datés, sans ISBN, sans homonyme exact titre+auteurs (preuve de support à vérifier):")
for i,b in books.items():
    if b["isbn"] or not b["publication_year"] or not b["publisher"] or not b["authors"] or len(by_key.get((norm(b["title"]),norm(b["authors"])),[]))!=1:
        continue
    if 2300<=i<3000 or 1900<=i<2000 or 1100<=i<1400:
        print(i,b["publication_year"],b["title"],b["authors"],b["publisher"],"; ".join(refs[i]),sep=" | ")
