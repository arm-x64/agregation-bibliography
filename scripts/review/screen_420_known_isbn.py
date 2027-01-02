import csv,json
from pathlib import Path
books={x['book_id']:x for x in json.load(open('../catalogue419-root.json'))['books']}
rows=list(csv.DictReader(open('data/review/date-edition-queue-419.csv')))
reviewed=set()
for p in Path('data/review').glob('date-edition-review-*.tsv'):
 for line in p.read_text(errors='replace').splitlines()[1:]:
  s=line.split('\t',1)[0].strip()
  if s.isdigit():reviewed.add(int(s))
for r in rows:
 if r['field']=='edition_label' and r['status']=='A_REVOIR' and r['isbn'] and int(r['book_id']) not in reviewed:
  b=books[int(r['book_id'])]
  print(b['book_id'],b['isbn'],b['publication_year'],b['title'],b['authors'],b['publisher'],sep='\t')
