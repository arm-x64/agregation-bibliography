#!/usr/bin/env python3
"""Reconcile exact field-level decisions and durable queue against prior release."""
import csv,json,hashlib,collections,sys
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()=='f530529869b400ccd1ec275966a6a637544708293fdfcbd3861951f633a1deb5'
books={b['book_id']:b for b in json.loads(raw)['books']};fields=('publication_year','edition_label')
prior=Path('data/review/date-edition-queue-415.csv');assert hashlib.sha256(prior.read_bytes()).hexdigest()=='964beaeb03a058d397b8857add0357df54b4b118fc3633e0b7ff6aaf9996d425'
key=lambda r:(int(r['book_id']),r['field'])
old={key(r):r for r in csv.DictReader(prior.open())};assert len(old)==3288
p=Path('data/review/editions-416.csv');rows=list(csv.DictReader(p.open()));assert len(rows)==len({r['book_id'] for r in rows})
changes={};isbns={}
for r in rows:
 i=int(r['book_id']);b=books[i];assert (r['isbn'] or None)==b['isbn']
 if r['proposed_isbn']!=r['isbn']:
  assert b['isbn'] is None and r['proposed_isbn'];isbns[i]=r['proposed_isbn']
 for f in fields:
  before=r[f] or None;after=r['proposed_'+f] or None
  if f=='publication_year':before=int(before) if before else None;after=int(after) if after else None
  assert before==b[f]
  if before!=after:
   assert before is None and after is not None and r['evidence'].strip();changes[i,f]=str(after)
q=Path('data/review/date-edition-queue-416.csv');queue=list(csv.DictReader(q.open()));keys=[key(r) for r in queue];assert set(keys)==set(old) and len(keys)==len(set(keys))
assert {key(r):r['value'] for r in queue if r['status']=='AJOUT_416'}==changes
for r in queue:
 o=old[key(r)];assert (r['status'],r['value'])==(o['status'],o['value']) if o['status'].startswith('AJOUT_') else True
 if r['status'].startswith('HOLD'):assert r['reason'].strip()
 if r['status'].startswith('AJOUT_'):assert r['value'] and r['evidence'].strip()
print('records',len(rows),'fields',dict(collections.Counter(f for i,f in changes)),'ISBN changes',len(isbns),'queue',dict(collections.Counter(r['status'] for r in queue)))
print('Decision SHA',hashlib.sha256(p.read_bytes()).hexdigest(),'Queue SHA',hashlib.sha256(q.read_bytes()).hexdigest())
