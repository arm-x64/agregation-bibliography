import csv,hashlib,collections
from pathlib import Path
prior=Path('data/review/isbn-queue-384.csv'); assert hashlib.sha256(prior.read_bytes()).hexdigest()=='8a1f0ee9da89a6daccb31983769d95dd44e535ab50668a9638aea1f8773f3f8c'
old={r['book_id']:r for r in csv.DictReader(prior.open())};newp=Path('data/review/isbn-queue-398.csv');new={r['book_id']:r for r in csv.DictReader(newp.open())}
assert len(old)==len(new)==1717 and old.keys()==new.keys()
assert {i for i in old if old[i]!=new[i]}=={'2899'}
assert old['2899']['status']=='HOLD_CONCRET' and new['2899']['status']=='AJOUT_398' and new['2899']['identified_isbn']=='9782903594121'
assert old['2899']['reason'] in new['2899']['prior_reason'] and old['2899']['evidence'] in new['2899']['prior_evidence']
for k in ('book_id','title','authors','publisher','volume','duplicate_candidates','original_citations','edition_label'):
    assert old['2899'][k]==new['2899'][k]
assert sum(r['status']=='HOLD_CONCRET' for r in new.values())==1524
print('ISBN queue: 1717 immutable historical IDs, 1524 HOLD_CONCRET + 1 AJOUT_398; exact delta and historical evidence preserved.',hashlib.sha256(newp.read_bytes()).hexdigest())
