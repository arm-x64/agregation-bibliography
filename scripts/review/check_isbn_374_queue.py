#!/usr/bin/env python3
import csv
from pathlib import Path
def read(path):return {int(r['book_id']):r for r in csv.DictReader(Path(path).open())}
a,b=(read(f'data/review/isbn-queue-{v}.csv') for v in (373,374));r=read('data/review/isbn-review-374.csv')
assert a.keys()==b.keys(); changed={i for i in a if a[i]!=b[i]};assert changed==set(r)=={200,209,216,713,766,1210,1222,2257,2282,2324}
assert all(a[i]['status']=='HOLD_CONCRET' and b[i]['status']=='AJOUT_374' and b[i]['last_review_checkpoint']=='374' for i in changed)
assert all(b[i]['prior_reason']==a[i]['reason'] and b[i]['prior_evidence']==a[i]['evidence'] for i in changed)
assert sum(x['status']=='HOLD_CONCRET' for x in b.values())==1548
print('374 queue: 10 targeted HOLD→ADD, 1707 unchanged, 1548 HOLD.')
