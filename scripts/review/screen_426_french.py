import csv,json
from pathlib import Path
d=json.loads(Path('../catalogue425-root.json').read_text())
q={int(r['book_id']):r for r in csv.DictReader(Path('data/review/date-edition-queue-425.csv').open()) if r['field']=='edition_label' and r['status']=='A_REVOIR' and not r['isbn']}
old=set()
for p in Path('data/review').glob('date-edition-review-*.tsv'):
 for r in csv.DictReader(p.open(),delimiter='\t'):
  try:old.add(int(r['book_id']))
  except (KeyError,ValueError):pass
for l in Path('logs/metadata/421_french_candidates.txt').read_text().splitlines():
 i=int(l.split('|')[0])
 if i in q and i not in old: print(l)
