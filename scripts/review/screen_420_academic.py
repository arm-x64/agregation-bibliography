import json,csv,re
from pathlib import Path
D=json.loads(Path('../catalogue419-root.json').read_text());books={b['book_id']:b for b in D['books']}
for r in csv.DictReader(Path('data/review/date-edition-queue-419.csv').open()):
 if r['field']=='publication_year' and r['status']=='A_REVOIR' and not r['isbn']:
  b=books[int(r['book_id'])]
  if re.search(r'Patrois|cours académique|article|conference|conférence|polycopié|notes de cours|ressource en ligne|exercice|journal|revue',r['isbn_hold_reason']+' '+str(b['notes'] or '')+' '+str(b['edition_label'] or ''),re.I) and re.search(r'nicolas.patrois|webusers.imj-prg|benjamin.dadoun|nthiery',r['citations']):print(r['book_id'],r['title'],r['authors'],r['isbn_hold_reason'],b['edition_label'],b['notes'],r['citations'],sep=' | ')
