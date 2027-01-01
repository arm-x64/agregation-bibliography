#!/usr/bin/env python3
"""A6: screen remaining no explicit candidate ISBN, focusing francophone titles."""
import csv,json,hashlib,re,collections
from pathlib import Path
raw=Path('../catalogue375-root.json').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='986111f4553f8150ad1903817054d28eacdd15b8966f0a4111c341e98af44f55'
books={b['book_id']:b for b in json.loads(raw)['books']}
seen={int(r['book_id']) for r in csv.DictReader(Path('logs/metadata/375_candidate_occurrences.tsv').open(),delimiter='\t')}
holds=[r for r in csv.DictReader(Path('data/review/isbn-queue-375.csv').open()) if r['status']=='HOLD_CONCRET' and int(r['book_id']) not in seen]
def french(r):
 t=r['title'].casefold();b=books[int(r['book_id'])]
 return (b.get('language')=='fr' or bool(re.search(r'[àâçéèêëîïôùûüœ]|\b(?:les|des|du|un|une|pour|cours|exercices|mathématiques|géométrie|algèbre|analyse|probabilités|d[’\']|théorie|statistique|éléments|introduction aux|calcul|initiation|nombres|groupes|fonctions|équations)\b',t)))
def eligible(r):
 return french(r) and r['authors'] and not r['duplicate_candidates']
fr=[r for r in holds if french(r)]
eligible_rows=[r for r in holds if eligible(r)]
keys=['book_id','title','authors','publisher','publication_year','priority','reason','evidence','original_citations']
with Path('logs/metadata/376_fr_screen.tsv').open('w') as f:
 w=csv.DictWriter(f,fieldnames=keys,delimiter='\t',extrasaction='ignore');w.writeheader();w.writerows(fr)
print('cohort',len(holds),'French heuristic',len(fr),'authors & no known duplicate',len(eligible_rows),'publisher among these',sum(bool(r['publisher']) for r in eligible_rows))
for r in eligible_rows:print(' | '.join(r[x] for x in keys[:7]))
