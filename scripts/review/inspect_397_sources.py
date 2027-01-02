import csv,json
from pathlib import Path
D=json.loads(Path('../catalogue396-root.json').read_bytes())
ids={int(r['book_id']) for r in csv.DictReader(open('data/review/date-edition-decisions-397.csv'))}
for s in D['sources']:
 if s['book_id'] not in ids: continue
 p=Path('data/csv')/s['source_filename']
 if not p.exists(): print('MISSING',s['book_id'],p);continue
 a=list(csv.DictReader(p.open(encoding='utf-8-sig'))); r=a[int(s['row'])-1]
 print(s['book_id'],s['source_filename'],s['row'],{k:r[k] for k in ('title','author','publisher','year','edition') if k in r})
