import csv,json,re
from pathlib import Path
D=json.loads(Path('../catalogue408-root.json').read_bytes())
seen=set()
for p in Path('data/review').glob('date-edition-review-*.tsv'):
 for r in csv.DictReader(p.open(),delimiter='\t'): seen.update(int(x) for x in r['book_id'].split(';') if x.isdecimal())
for p in Path('data/review').glob('editions-*.csv'):
 if int(p.stem.split('-')[-1])<386:continue
 for r in csv.DictReader(p.open()):
  if r.get('book_id','').isdigit():seen.add(int(r['book_id']))
for r in csv.DictReader(Path('data/review/date-edition-queue-408.csv').open()):
 if r['field']=='publication_year' and r['status']=='A_REVOIR' and not r['isbn'] and int(r['book_id']) not in seen:
  b=next(b for b in D['books'] if b['book_id']==int(r['book_id']))
  if b['edition_label'] or re.search(r'\b(19|20)\d\d\b',r['isbn_hold_reason']): print(r['book_id'],r['title'],r['authors'],r['publisher'],b['edition_label'],r['isbn_hold_reason'],r['citations'],sep=' | ')
