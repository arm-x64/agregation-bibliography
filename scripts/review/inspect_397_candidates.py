import json,csv,sys
from pathlib import Path
D=json.loads(Path('../catalogue396-root.json').read_bytes()); Q={(int(x['book_id']),x['field']):x for x in csv.DictReader(open('data/review/date-edition-queue-396.csv'))}
ids=map(int,sys.argv[1:]); refs={}
for s in D['sources']: refs.setdefault(s['book_id'],[]).append((s['source_filename'],s['row']))
B={b['book_id']:b for b in D['books']}
for i in ids:
 b=B[i];print(i,b['title'],b['authors'],b['publisher'],b['publication_year'],b['edition_label'],b['isbn'],Q.get((i,'publication_year'),{}).get('status'),refs.get(i))
