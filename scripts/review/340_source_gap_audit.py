#!/usr/bin/env python3
"""Find explicit source metadata gaps. No mutations to data."""
import csv, json, hashlib, sys
from pathlib import Path
raw=Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="3312aa4ec4f9d753ee11d2312d48a484b40ed43b7f09c3236ef8a419f4c28797"
data=json.loads(raw)
books={b['book_id']:b for b in data['books']}
cache={}
for s in data['sources']:
    i=s['book_id']
    if not (1100<=i<1500 or 2300<=i<3000): continue
    b=books[i]
    f=s['source_filename']
    if f not in cache:
        with (Path('data/csv')/f).open(encoding='utf-8-sig',newline='') as src:
            cache[f]=list(csv.DictReader(src,delimiter=';' if f=='agreg.org__data__uploads__rapports__rapport_2026.csv' else ','))
    r=cache[f][s['row']-1]
    proposed={field:r.get(source) for field,source in [('publication_year','year'),('isbn','ISBN'),('edition_label','edition')] if b[field] is None and (r.get(source) or '').strip()}
    if proposed: print(i,f,s['row'],b['title'],proposed)
