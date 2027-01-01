#!/usr/bin/env python3
import csv
from pathlib import Path
def read(path):return {int(r['book_id']):r for r in csv.DictReader(Path(path).open())}
a,b=(read(f'data/review/isbn-queue-{v}.csv') for v in (375,376));r=read('data/review/isbn-review-376.csv')
assert a.keys()==b.keys(); changed={i for i in a if a[i]!=b[i]};assert changed==set(r)=={263,1438,1870}
assert all(a[i]['status']=='HOLD_CONCRET' and b[i]['status']=='AJOUT_376' and b[i]['last_review_checkpoint']=='376' for i in changed)
assert all(b[i]['prior_reason']==a[i]['reason'] and b[i]['prior_evidence']==a[i]['evidence'] for i in changed)
assert sum(x['status']=='HOLD_CONCRET' for x in b.values())==1538
print('376 queue: 3 targeted HOLD→ADD, 1714 unchanged, 1538 HOLD.')
