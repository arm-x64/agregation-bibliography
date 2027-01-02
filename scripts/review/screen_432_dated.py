import csv,json
from pathlib import Path
books={b['book_id']:b for b in json.loads(Path('../catalogue431-root.json').read_text())['books']}
old=set()
for p in Path('data/review').glob('date-edition-review-*.tsv'):
 for r in csv.DictReader(p.open(),delimiter='\t'):
  try:old.add(int(r['book_id']))
  except (KeyError,ValueError):pass
for r in csv.DictReader(Path('data/review/date-edition-queue-431.csv').open()):
 i=int(r['book_id']); b=books[i]
 if r['field']=='edition_label' and r['status']=='A_REVOIR' and not r['isbn'] and b['publication_year'] and i not in old: print(i,r['title'],r['authors'],r['publisher'],b['publication_year'],r['isbn_hold_reason'],r['citations'],sep=' | ')
