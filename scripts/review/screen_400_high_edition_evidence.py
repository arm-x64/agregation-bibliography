import csv,re
from pathlib import Path
exclude={2503,2504,2515,2569,2588,2645,2794,2817,2899,3153,2735,3024}
queue=[r for r in csv.DictReader(open('data/review/date-edition-queue-399.csv')) if r['field']=='edition_label' and r['status']=='A_REVOIR' and int(r['book_id'])>=2500 and r['isbn'] and int(r['book_id']) not in exclude]
ids={r['book_id']:r for r in queue}
for r in queue:
 print(' | '.join(r[x] for x in ('book_id','isbn','title','authors','publisher','isbn_hold_reason','citations')))
print('\nPrevious exact records with edition qualifiers:')
for f in sorted(Path('data/review').glob('editions-*.csv')):
 if not re.fullmatch(r'editions-\d+\.csv',f.name):continue
 for r in csv.DictReader(f.open()):
  if r.get('book_id') not in ids:continue
  ev=r.get('evidence','') or ''
  if ev and re.search(r'(?:premi[eè]re|seconde|[1-9](?:e|ème|st|nd|rd|th)|refondue|nouvelle|revue|réimpression|reprint|édition augmentée|corrigée)\s*(?:éd|edition|édition)?',ev,re.I):
   if int(f.stem.split('-')[-1])<386:print(r['book_id'],f.name,ev)
