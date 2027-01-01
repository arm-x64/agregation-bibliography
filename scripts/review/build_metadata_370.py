#!/usr/bin/env python3
"""Construct guarded checkpoint370 from archive369."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_369.py').read_text()
src=src.replace('isbn_decisions_369','isbn_decisions_370').replace('AJOUT_369','AJOUT_370').replace('checkpoint 368','checkpoint 369').replace('6e29166bb6b4eb1ba8cc5e247ab2ea02b241ea2a0126792b38a86d23e613e2c1','a0d468c85997ff7f94cbd8c3347b1d3a85e474ef857ec6648f2874427c39871f').replace("data['version']==368","data['version']==369").replace('==1578','==1576').replace('i in {1823,1866}','i == 3167')
Path('scripts/review/metadata_370.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-370.csv',encoding='utf-8')))
count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/369_metadata.inc','sql/data/369_metadata.sql','sql/data/369_metadata_preview.sql','sql/data/369_metadata_undo.sql','scripts/tests/369_metadata.sql','scripts/tests/369_metadata_reject.sql','scripts/tests/369_metadata_publisher_reject.sql','scripts/tests/369_non_metadata.sql','scripts/bash/restore_369_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('369_metadata','370_metadata'),('369_non_metadata','370_non_metadata'),('expected_metadata_369','expected_metadata_370'),('undo369metadata','undo370metadata'),('369 metadata','370 metadata'),('editions-369','editions-370'),('test369metadata','test370metadata'),('77053a6c1191450ba46a69f8d2ff2d38d79963326cb144882af5a65a2e513daa',sha),('2320-368','2320-369'),('PGPORT=55803','PGPORT=55813')]:s=s.replace(old,new)
 s=re.sub(r' <> 2\b',' <> '+str(count),s).replace('== 2 ]]','== '+str(count)+' ]]').replace('2 ISBN additions',f'{count} ISBN additions').replace(' <> 1576',' <> '+str(1576-count)).replace('book_id=1823','book_id=3167').replace('book_id IN (1823,1866)','book_id=3167')
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782311003505',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('369','370'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
