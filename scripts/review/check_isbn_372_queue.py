#!/usr/bin/env python3
import csv
from pathlib import Path
def read(path):return {int(r['book_id']):r for r in csv.DictReader(Path(path).open())}
a,b=(read(f'data/review/isbn-queue-{v}.csv') for v in (371,372));r=read('data/review/isbn-review-372.csv')
assert a.keys()==b.keys(); changed={i for i in a if a[i]!=b[i]};assert changed==set(r)=={971,1576,1708,1891,3162}
assert all(a[i]['status']=='HOLD_CONCRET' and b[i]['status']=='AJOUT_372' and b[i]['last_review_checkpoint']=='372' for i in changed)
assert all(b[i]['prior_reason']==a[i]['reason'] and b[i]['prior_evidence']==a[i]['evidence'] for i in changed)
assert sum(x['status']=='HOLD_CONCRET' for x in b.values())==1562
print('372 queue: 5 targeted HOLD→ADD, 1712 unchanged, 1562 HOLD.')
