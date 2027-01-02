#!/usr/bin/env python3
"""Reproduce the ISBN completion totals and priority/hold group counts from the durable queue."""
import csv,collections,hashlib,json,re,sys
from pathlib import Path
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70"
books=json.loads(raw)["books"];byid={b["book_id"]:b for b in books}
p=base/"data/review/isbn-queue-382.csv"
assert hashlib.sha256(p.read_bytes()).hexdigest()=="f4ca5723105651225ea43e28c7720c2952d6043dac1dadf10dc500576d805229"
q=list(csv.DictReader(p.open()))
h=[r for r in q if r["status"]=="HOLD_CONCRET"]
a=[r for r in q if r["status"].startswith("AJOUT_")]
assert len(q)==1717 and len(h)==1527 and len(a)==190
assert len(books)==2320 and sum(b["isbn"] is not None for b in books)==793
assert {int(r["book_id"]) for r in h}=={b["book_id"] for b in books if b["isbn"] is None}
assert all(byid[int(r["book_id"])]["isbn"]==r["identified_isbn"] for r in a)
pats={
"collision déjà attribué":r"collision|déjà (?:attribué|affecté|présent|sur|renseigné|assigné|enregistré)|(?:ne pas|aucun) (?:transférer|recopier|dupliquer|réattribuer|reporter)|doublon",
"ambiguïté d'édition/tirage/support":r"édition|tirage|reimpression|réimpression|reliure|manifestation|support|papier|numérique|ebook|format",
"ancien/sans ISBN":r"pré[- ]?isbn|avant (?:l['’])?isbn|sans isbn|sans identifiant|aucun isbn|sans numéro|absence d.isbn",
"identité insuffisamment précise":r"identité|titre (?:générique|court|tronqué|incomplet|ambigu|collectif)|auteur|volume|tome|notice agrégée|citation courte|abrégé",
"article/cours/non-monographie":r"article|polycopié|notes de cours|cours en ligne|manuscrit|document universitaire|thèse|rapport|revue|périodique|site web|ressource libre",
"source/accès insuffisant":r"inaccessible|introuvable|non résolu|non vérifié|sans preuve|pas de preuve|insuffisant|ne distingue|ne discrimin|pas d.indication|non identifié"
}
print("Baseline 341 603/2320; +190 verified; final 382 793/2320; missing 1527; initial queue 1717 = 190 additions + 1527 explicit hold; active initial queue 0")
print("Coverage before %.2f%%, after %.2f%%, +%.2f percentage points, gain relative %.2f%%"%(100*603/2320,100*793/2320,100*190/2320,100*190/603))
print("Priorities, exact mutually exclusive:")
for k,v in sorted(collections.Counter(r["priority"] for r in h).items()):print(k,v)
print("Reason text indicators (overlap, heuristic not mutually exclusive):")
for k,pat in pats.items():print(k, sum(bool(re.search(pat,r["reason"],re.I)) for r in h))
print("Other fields:",len([b for b in books if b["publication_year"] is not None]),len([b for b in books if b["edition_label"] is not None]),len([b for b in books if b["subject"] is not None]))
print("All 190 recorded identifiers exactly match published books; all 1527 holds retain NULL.")
