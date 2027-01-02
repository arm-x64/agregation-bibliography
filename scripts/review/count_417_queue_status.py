import csv,json,collections,sys
from pathlib import Path
q=list(csv.DictReader(Path(sys.argv[1]).open()))
b=json.loads(Path(sys.argv[2]).read_bytes())['books']
for s in ('A_REVOIR','HOLD_DATE','HOLD_EDITION'):
 rows=[x for x in q if x['status']==s]
 print(s,len(rows),dict(collections.Counter(x['field'] for x in rows)),len({x['book_id'] for x in rows}))
active=[r for r in q if r['status']=='A_REVOIR']
print('active distinct',len({r['book_id'] for r in active}))
print('all missing', {f:sum(x[f] is None for x in b) for f in ('publication_year','edition_label','isbn')})
