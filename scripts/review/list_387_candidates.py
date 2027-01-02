import csv,json,sys
from pathlib import Path
books={b['book_id']:b for b in json.loads(Path(sys.argv[1]).read_text())['books']}
q=list(csv.DictReader(Path('data/review/date-edition-queue-386.csv').open()))
for r in q:
    i=int(r['book_id']); b=books[i]
    if r['field']=='edition_label' and r['status']=='A_REVOIR' and b['isbn'] and not r['evidence']:
        print(i,b['isbn'],b['publication_year'],b['publisher'],b['title'],sep='\t')
