import json,csv,sys
from pathlib import Path
D=json.loads(Path('../catalogue397-root.json').read_bytes()); Q={(int(x['book_id']),x['field']):x for x in csv.DictReader(open('data/review/date-edition-queue-397.csv'))}
B={b['book_id']:b for b in D['books']}; refs={}
for s in D['sources']: refs.setdefault(s['book_id'],[]).append((s['source_filename'],s['row']))
for i in map(int,sys.argv[1:]):
 b=B[i];print(i,b['title'],b['authors'],b['publisher'],b['publication_year'],b['edition_label'],b['isbn'],{f:Q.get((i,f),{}).get('status') for f in ('publication_year','edition_label')},refs.get(i))
