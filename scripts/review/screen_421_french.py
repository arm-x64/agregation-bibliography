import csv,json,re
from pathlib import Path
books={b['book_id']:b for b in json.loads(Path('../catalogue420-root.json').read_text())['books']}
for r in csv.DictReader(Path('data/review/date-edition-queue-420.csv').open()):
 if r['status']=='A_REVOIR' and not r['isbn'] and r['field']=='edition_label' and re.search(r'Hermann|PUF|Masson|Ellipses|Vuibert|Dunod',r['publisher'],re.I):
  b=books[int(r['book_id'])]; print(r['book_id'],r['title'],r['authors'],r['publisher'],b['publication_year'],r['isbn_hold_reason'],sep=' | ')
