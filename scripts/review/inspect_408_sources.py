import csv,json,sys
from pathlib import Path
D=json.loads(Path('../catalogue407-root.json').read_bytes())
ids=set(map(int,sys.argv[1:]))
for s in D['sources']:
 if s['book_id'] not in ids: continue
 p=Path('data/csv_repaired')/s['source_filename']
 if not p.exists(): p=Path('data/csv')/s['source_filename']
 if not p.exists(): print('MISSING',s['book_id'],p);continue
 a=list(csv.DictReader(p.open(encoding='utf-8-sig'))); r=a[int(s['row'])-1]
 print(s['book_id'],s['source_filename'],s['row'],{k:r[k] for k in ('title','author','publisher','year','edition') if k in r})
