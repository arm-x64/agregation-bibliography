#!/usr/bin/env python3
"""Independent exact one-row reconciliation of the historical ISBN queue."""
import csv, hashlib, json, sys
from pathlib import Path
prior = Path('data/review/isbn-queue-384.csv')
assert hashlib.sha256(prior.read_bytes()).hexdigest() == '8a1f0ee9da89a6daccb31983769d95dd44e535ab50668a9638aea1f8773f3f8c'
old = {int(r['book_id']):r for r in csv.DictReader(prior.open())}
new = {int(r['book_id']):r for r in csv.DictReader(Path('data/review/isbn-queue-398.csv').open())}
assert len(old) == len(new) == 1717 and old.keys() == new.keys()
assert {i for i in old if old[i] != new[i]} == {2899}
row = new[2899]; assert old[2899]['status'] == 'HOLD_CONCRET' and row['status'] == 'AJOUT_398'
isbn = row['identified_isbn']; assert isbn == '9782903594121'
assert sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(isbn))%10 == 0
baseline = json.loads(Path(sys.argv[1]).read_text())
assert baseline['version'] == 397
assert all(b['isbn'] not in {isbn,'2903594120'} for b in baseline['books'])
assert sum(r['status']=='HOLD_CONCRET' for r in new.values()) == 1524
assert sum(r['status'].startswith('AJOUT_') for r in new.values()) == 193
print('ISBN queue: 1 exact new identifier, 193 cumulative additions, 1524 retained holds; all 1716 other rows identical')
