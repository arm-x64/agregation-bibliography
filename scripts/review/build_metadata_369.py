#!/usr/bin/env python3
"""Construct guarded checkpoint369 from archive368."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_368.py').read_text()
src=src.replace('isbn_decisions_368','isbn_decisions_369').replace('AJOUT_368','AJOUT_369').replace('checkpoint 366','checkpoint 368').replace('1a8596eb788ed4b8e7a41c4ff34a0a58b0c05984e745f8a58d7a8cecee7685c0','6e29166bb6b4eb1ba8cc5e247ab2ea02b241ea2a0126792b38a86d23e613e2c1').replace("data['version']==366","data['version']==368").replace('==1581','==1578').replace('i in {1377,1565,1570}','i in {1823,1866}')
Path('scripts/review/metadata_369.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-369.csv',encoding='utf-8')))
count=len(rows);assert count==2
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/368_metadata.inc','sql/data/368_metadata.sql','sql/data/368_metadata_preview.sql','sql/data/368_metadata_undo.sql','scripts/tests/368_metadata.sql','scripts/tests/368_metadata_reject.sql','scripts/tests/368_metadata_publisher_reject.sql','scripts/tests/368_non_metadata.sql','scripts/bash/restore_368_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('368_metadata','369_metadata'),('368_non_metadata','369_non_metadata'),('expected_metadata_368','expected_metadata_369'),('undo368metadata','undo369metadata'),('368 metadata','369 metadata'),('editions-368','editions-369'),('test368metadata','test369metadata'),('fd4906a53f27057796d4288afe2dc812c9ffb8e27c3a256cb4d184b14235e6ce',sha),('2320-366','2320-368'),('PGPORT=55793','PGPORT=55803')]:s=s.replace(old,new)
 s=re.sub(r' <> 3\b',' <> '+str(count),s).replace('== 3 ]]','== '+str(count)+' ]]').replace('3 ISBN additions',f'{count} ISBN additions').replace(' <> 1578',' <> '+str(1578-count)).replace('book_id=1377','book_id=1823').replace('book_id IN (1377,1565,1570)','book_id IN (1823,1866)')
 if name.endswith('.sh'):s=s.replace('[[ $status == 2 ]]','[[ $status == 3 ]]')
 if name.endswith('_reject.sql'):
  s=s.replace('9782842250898',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('368','369'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
