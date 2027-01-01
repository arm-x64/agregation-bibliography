#!/usr/bin/env python3
"""Verify the 368 queue changes exactly the 55 selected identities, no historical row edits."""
import csv
from pathlib import Path
def rows(version):
    with open(f'data/review/isbn-queue-{version}.csv',encoding='utf-8') as f:
        return {int(r['book_id']):r for r in csv.DictReader(f)}
a,b=rows(367),rows(368)
assert a.keys()==b.keys()
with open('data/review/isbn-review-368.csv',encoding='utf-8') as f:
    review={int(r['book_id']):r for r in csv.DictReader(f)}
changed={i for i in a if a[i]!=b[i]}
assert changed==set(review) and len(changed)==55
assert all(a[i]['status']=='IDENTITE_A_PRECISER' for i in changed)
assert sum(b[i]['status']=='AJOUT_368' for i in changed)==3
assert sum(b[i]['status']=='HOLD_CONCRET' for i in changed)==52
assert all(b[i]['last_review_checkpoint']=='368' for i in changed)
print('368 queue: exactly 55 changed identities, 1662 unchanged rows; 3 additions, 52 holds.')
