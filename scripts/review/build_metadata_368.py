#!/usr/bin/env python3
"""Construct guarded checkpoint368 from archive366; review367 was documentary only."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_366.py').read_text()
src=src.replace('isbn_decisions_366','isbn_decisions_368').replace('AJOUT_366','AJOUT_368').replace('checkpoint 365','checkpoint 366').replace('eddbc4b967d54fc6f2cf535f5bd55a3db27e99da7de025b4f672a7e954b001b2','1a8596eb788ed4b8e7a41c4ff34a0a58b0c05984e745f8a58d7a8cecee7685c0').replace("data['version']==365","data['version']==366").replace('==1583','==1581').replace('i in {1149,1321}','i in {1377,1565,1570}')
Path('scripts/review/metadata_368.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-368.csv',encoding='utf-8')))
count=len(rows);assert count==3
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/366_metadata.inc','sql/data/366_metadata.sql','sql/data/366_metadata_preview.sql','sql/data/366_metadata_undo.sql','scripts/tests/366_metadata.sql','scripts/tests/366_metadata_reject.sql','scripts/tests/366_metadata_publisher_reject.sql','scripts/tests/366_non_metadata.sql','scripts/bash/restore_366_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('366_metadata','368_metadata'),('366_non_metadata','368_non_metadata'),('expected_metadata_366','expected_metadata_368'),('undo366metadata','undo368metadata'),('366 metadata','368 metadata'),('editions-366','editions-368'),('test366metadata','test368metadata'),('4af9510591a2a97220bcb8371365c7ce06f5709001929e369f3f46eec0fc1b8f',sha),('2320-365','2320-366'),('PGPORT=55783','PGPORT=55793')]:s=s.replace(old,new)
 s=re.sub(r' <> 2\b',' <> '+str(count),s).replace('== 2 ]]','== '+str(count)+' ]]').replace('2 ISBN additions',f'{count} ISBN additions').replace(' <> 1581',' <> '+str(1581-count)).replace('book_id=1149','book_id=1377').replace('book_id IN (1149,1321)','book_id IN (1377,1565,1570)')
 if name.endswith('_reject.sql'):
  s=s.replace('9782705658557',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('366','368'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
