#!/usr/bin/env python3
import csv
from pathlib import Path
def read(path):return {int(r['book_id']):r for r in csv.DictReader(Path(path).open())}
a,b=(read(f'data/review/isbn-queue-{v}.csv') for v in (372,373));r=read('data/review/isbn-review-373.csv')
assert a.keys()==b.keys(); changed={i for i in a if a[i]!=b[i]};assert changed==set(r)=={1090,1619,1816,2210}
assert all(a[i]['status']=='HOLD_CONCRET' and b[i]['status']=='AJOUT_373' and b[i]['last_review_checkpoint']=='373' for i in changed)
assert all(b[i]['prior_reason']==a[i]['reason'] and b[i]['prior_evidence']==a[i]['evidence'] for i in changed)
assert sum(x['status']=='HOLD_CONCRET' for x in b.values())==1558
print('373 queue: 4 targeted HOLD→ADD, 1713 unchanged, 1558 HOLD.')
