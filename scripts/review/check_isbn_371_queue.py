#!/usr/bin/env python3
import csv
from pathlib import Path
def read(path):
 return {int(r['book_id']):r for r in csv.DictReader(Path(path).open())}
a,b=(read(f'data/review/isbn-queue-{v}.csv') for v in (370,371));r=read('data/review/isbn-review-371.csv')
assert a.keys()==b.keys(); changed={i for i in a if a[i]!=b[i]};assert changed==set(r)=={228,1227,1379,1625,1700,1995,1998,2179}
assert all(a[i]['status']=='HOLD_CONCRET' and b[i]['status']=='AJOUT_371' and b[i]['last_review_checkpoint']=='371' for i in changed)
assert all(b[i]['prior_reason']==a[i]['reason'] and b[i]['prior_evidence']==a[i]['evidence'] for i in changed)
assert sum(x['status']=='HOLD_CONCRET' for x in b.values())==1567
print('371 queue: 8 targeted HOLD→ADD, 1709 unchanged, 1567 HOLD.')
