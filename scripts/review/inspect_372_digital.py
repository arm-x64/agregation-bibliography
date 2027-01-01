#!/usr/bin/env python3
import csv,json,re,hashlib
from pathlib import Path
repo=Path('../bib-371-metadata'); q=list(csv.DictReader((repo/'data/review/isbn-queue-371.csv').open()))
selected=[r for r in q if r['priority']=='3_NUMERIQUE_LIEN' and r['status']=='HOLD_CONCRET']
print('Selected',len(selected))
assert len(selected)==35
for r in selected:
 print('\n',r['book_id'],r['title'],r['authors'],r['publisher'],r['publication_year'],r['edition_label'],r['reason'])
 for loc in r['original_citations'].split('; '):
  f,_,n=loc.rpartition(':');p=repo/'data/csv'/f
  if not p.exists():continue
  with p.open(encoding='utf-8-sig') as file:
   sample=file.read(4096);file.seek(0);dialect=csv.Sniffer().sniff(sample,delimiters=',;');rows=list(csv.reader(file,dialect=dialect));print(loc,rows[int(n)])
print('\nKnown new ISBN collision check:',[(r['book_id'],r['identified_isbn']) for r in q if r['identified_isbn'] in ('9782340102743','9782100744763')])
