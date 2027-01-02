import csv,re,json
from pathlib import Path
books={b['book_id']:b for b in json.loads(Path('../catalogue415-root.json').read_text())['books']}
for r in csv.DictReader(Path('data/review/date-edition-queue-415.csv').open()):
 if r['field']=='edition_label' and r['status']=='A_REVOIR':
  b=books[int(r['book_id'])]; blob=' '.join(str(b.get(k) or '') for k in ('publisher','title','notes','authors'))
  if re.search(r'Dover|Gabay|Chelsea|\bMir\b|fac.sim|réimpr|traduit|translated|traduction|Quarteroni|Sacco|Saleri|Bakhvalov|Dunod.*Dieudonn',blob,re.I):print(r['book_id'],r['title'],r['authors'],r['publisher'],r['isbn'],r['citations'],b['notes'],sep=' | ')
