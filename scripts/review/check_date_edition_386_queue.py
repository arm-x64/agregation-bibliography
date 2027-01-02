#!/usr/bin/env python3
import csv, json, hashlib, collections, sys
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()=='2cefadfee95d01d88e6e3fec47e58a13658bdde8a46aa8da1865df608cdac348'
books={b['book_id']:b for b in json.loads(raw)['books']};fields=('publication_year','edition_label');base={(i,f) for i,b in books.items() for f in fields if b[f] is None};assert len(base)==3288
p=Path('data/review/editions-386.csv');assert hashlib.sha256(p.read_bytes()).hexdigest()=='d17e2a1c194617fc1852dafe70c83365457eb52abad8a47ca4a9580ef393faa1'
rows=list(csv.DictReader(p.open()));assert len(rows)==len({r['book_id'] for r in rows})==103
changes={}
for r in rows:
 i=int(r['book_id']);b=books[i];assert (r['isbn'] or None)==b['isbn']==(r['proposed_isbn'] or None)
 for f in fields:
  old=r[f] or None;new=r['proposed_'+f] or None
  if f=='publication_year':old=int(old) if old else None;new=int(new) if new else None
  assert old==b[f]
  if old!=new:
   assert old is None and new is not None and r['evidence'].strip();changes[i,f]=str(new)
assert collections.Counter(f for i,f in changes)=={'publication_year':90,'edition_label':25}
q=Path('data/review/date-edition-queue-386.csv');assert hashlib.sha256(q.read_bytes()).hexdigest()=='4f338a9ff7048cbcf348e033927eb0ba9d85f5483a6a7c8dea99b358338bb383'
queue=list(csv.DictReader(q.open()));keys=[(int(r['book_id']),r['field']) for r in queue];assert set(keys)==base and len(keys)==len(set(keys))
counts=collections.Counter(r['status'] for r in queue);assert counts=={'A_REVOIR':3154,'AJOUT_386':115,'HOLD_DATE':19}
assert {(int(r['book_id']),r['field']):r['value'] for r in queue if r['status']=='AJOUT_386'}==changes
assert all(r['reason'].strip() for r in queue if r['status']=='HOLD_DATE')
print('103 records; 90 publication years, 25 edition labels; ISBN unchanged; queue',dict(counts))
