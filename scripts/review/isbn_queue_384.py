#!/usr/bin/env python3
"""Update only explicit targeted HOLD_CONCRET rows, preserving all other decisions."""
import csv, hashlib, json, sys
from pathlib import Path
from collections import Counter
from isbn_decisions_384 import REVIEWED
SHA='0506b24fc4f41c715b39d0a48e448cd4079515e69355b32ca4a06e1a838327db'
raw=Path(sys.argv[1]).read_bytes();assert hashlib.sha256(raw).hexdigest()==SHA
data=json.loads(raw);assert data['version']==383
books={b['book_id']:b for b in data['books']}; before={i for i,b in books.items() if b['isbn'] is None};assert len(before)==1526
with open('data/review/isbn-queue-383.csv',encoding='utf-8') as f: queue=list(csv.DictReader(f));fields=list(queue[0])
assert len(queue)==1717 and len({int(r['book_id']) for r in queue})==1717
assert {int(r['book_id']) for r in queue if r['status']=='HOLD_CONCRET'}==before
assert len(REVIEWED)==1 and REVIEWED.keys()<=before
updated=[];ledger=[]
for row in queue:
 i=int(row['book_id'])
 if i in REVIEWED:
  assert row['status']=='HOLD_CONCRET';status,isbn,reason,evidence=REVIEWED[i];assert status=='AJOUT_384' and isbn
  ledger.append(dict(book_id=i,review_date='2027-01-01',checkpoint=384,prior_status=row['status'],status=status,proposed_isbn=isbn,reason=reason,evidence=evidence,prior_reason=row['reason'],prior_evidence=row['evidence']))
  row=dict(row,status=status,reason=reason,evidence=evidence,last_review_date='2027-01-01',last_review_checkpoint=384,prior_status=row['status'],prior_reason=row['reason'],prior_evidence=row['evidence'],identified_isbn=isbn)
 updated.append(row)
assert {int(r['book_id']) for r in updated if r['status']=='HOLD_CONCRET'}==before-REVIEWED.keys()
for path,rows,columns in [('data/review/isbn-queue-384.csv',updated,fields),('data/review/isbn-review-384.csv',ledger,list(ledger[0]))]:
 with open(path,'w',newline='',encoding='utf-8') as f:
  w=csv.DictWriter(f,fieldnames=columns,lineterminator='\n');w.writeheader();w.writerows(rows)
print('Targeted additions:',len(ledger),Counter(r['status'] for r in updated))
