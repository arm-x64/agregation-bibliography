#!/usr/bin/env python3
"""Verify the 369 queue changes exactly the 55 selected identities, no historical row edits."""
import csv
from pathlib import Path
def rows(version):
    with open(f'data/review/isbn-queue-{version}.csv',encoding='utf-8') as f:
        return {int(r['book_id']):r for r in csv.DictReader(f)}
a,b=rows(368),rows(369)
assert a.keys()==b.keys()
with open('data/review/isbn-review-369.csv',encoding='utf-8') as f:
    review={int(r['book_id']):r for r in csv.DictReader(f)}
changed={i for i in a if a[i]!=b[i]}
assert changed==set(review) and len(changed)==55
assert all(a[i]['status']=='IDENTITE_A_PRECISER' for i in changed)
assert sum(b[i]['status']=='AJOUT_369' for i in changed)==2
assert sum(b[i]['status']=='HOLD_CONCRET' for i in changed)==53
assert all(b[i]['last_review_checkpoint']=='369' for i in changed)
print('369 queue: exactly 55 changed identities, 1662 unchanged rows; 2 additions, 53 holds.')
