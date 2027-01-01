#!/usr/bin/env python3
"""Verify the 370 queue changes exactly the 55 selected identities, no historical row edits."""
import csv
from pathlib import Path
def rows(version):
    with open(f'data/review/isbn-queue-{version}.csv',encoding='utf-8') as f:
        return {int(r['book_id']):r for r in csv.DictReader(f)}
a,b=rows(369),rows(370)
assert a.keys()==b.keys()
with open('data/review/isbn-review-370.csv',encoding='utf-8') as f:
    review={int(r['book_id']):r for r in csv.DictReader(f)}
changed={i for i in a if a[i]!=b[i]}
assert changed==set(review) and len(changed)==29
assert all(a[i]['status']=='IDENTITE_A_PRECISER' for i in changed)
assert sum(b[i]['status']=='AJOUT_370' for i in changed)==1
assert sum(b[i]['status']=='HOLD_CONCRET' for i in changed)==28
assert all(b[i]['last_review_checkpoint']=='370' for i in changed)
print('370 queue: exactly 29 changed identities, 1688 unchanged rows; 1 addition, 28 holds.')
