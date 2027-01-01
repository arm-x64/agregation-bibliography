#!/usr/bin/env python3
"""A8: screen all holds for title/author and publisher-format evidence gaps."""
import csv,json,hashlib,re,collections
from pathlib import Path
p=Path('data/review/isbn-queue-377.csv');assert hashlib.sha256(p.read_bytes()).hexdigest()=='1178e3264b8cf172c248e3f3c333bec0fd5168483ae2325b0ca8f5a70f0fc1b2'
braw=Path('../catalogue377-root.json').read_bytes();assert hashlib.sha256(braw).hexdigest()=='20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681'
books={b['book_id']:b for b in json.loads(braw)['books']}
h=[r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET'];assert len(h)==1536
# Hierarchical screen, not proof: leave genuine existing holds unchanged, identify authority gaps.
def classify(r):
 t=r['reason'].casefold();e=r['evidence'].casefold()
 if not r['authors']:return 'auteur_absent'
 if r['duplicate_candidates'] or re.search(r'déjà|doublon|ne pas (?:recopier|transférer|dupliquer|réutiliser)|identique.*notice|autre notice.*même|isbn.*attribué',t):return 'collision_ou_doublon'
 if re.search(r'agrégat|agrégée|plusieurs tomes|(?:titre|ouvrage|citation).*(?:tronqu|générique|abrégé)|tomes? .* (?:non précisé|indéterminé)|sans titre|collection|plusieurs volumes|pas de titre|groupe .*volume',t):return 'identité_volume'
 if re.search(r'pré-isbn|avant isbn|(?:ancienne|originale).*(?:sans isbn|pré-isbn)|sans isbn.*(?:196[0-9]|1970)',t):return 'pré_isbn'
 if re.search(r'article|académique|thèse|mémoire|conférence|document numérique|notes? de cours|exercice.*feuille|ressource.*cours|polycopié|pdf.*(?:universit|auteur|cours|extrait)|lien.*pdf.*(?:cours|sans isbn)',t):return 'non_monographie'
 if re.search(r'plusieurs (?:éditions|formats|tirages|reliures|manifestations)|multiples (?:éditions|formats|tirages|reliures)|concurrent|plusieurs .*ISBN|papier.*(?:vs|et).*numérique|papier.*(?:vs|et).*ebook|support.*(?:distinct|mixte)|formats? distincts|editions? distinctes|édition.*(?:première|seconde).*édition|première.*seconde|broché.*relié|relié.*broché|hardcover.*paperback|paperback.*hardcover|imprimé.*eisbn|papier.*eisbn|print.*ebook',t):return 'manifestations_concurrentes'
 if re.search(r'bnf|sudoc',e) and re.search(r'aucun|aucune|pas de|sans|insuffisant|incertain|ambigu',t):return 'autorité_déjà_examinée'
 if not r['publisher']:return 'éditeur_absent'
 if re.search(r'éditeur.*(?:non|absent|inconnu|introuvable)|manifestation.*(?:non|pas)|support.*(?:non|pas)|isbn.*(?:non|pas)|preuve|témo[in]|aucun.*isbn|édition.*(?:non|pas)|inaccessible|indétermin|incertain|non établi|non détermin',t):return 'lacune_éditeur_autorité'
 return 'autre_à_lire'
for r in h:r['screen']=classify(r)
keys=['book_id','title','authors','publisher','publication_year','edition_label','priority','screen','reason','evidence','original_citations']
with Path('logs/metadata/378_publisher_screen.tsv').open('w') as f:
 w=csv.DictWriter(f,fieldnames=keys,delimiter='\t',extrasaction='ignore');w.writeheader();w.writerows(h)
print('HOLD',len(h),'screen buckets',collections.Counter(r['screen'] for r in h))
for r in h:
 if r['screen'] in ('lacune_éditeur_autorité','autre_à_lire','éditeur_absent'):
  print(' | '.join(r[x] for x in keys[:9]))
