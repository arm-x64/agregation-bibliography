#!/usr/bin/env python3
"""Construct guarded 371 metadata from actual archive370 and selected closure findings."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_370.py').read_text()
src=src.replace('isbn_decisions_370','isbn_decisions_371').replace('AJOUT_370','AJOUT_371').replace('checkpoint 369','checkpoint 370').replace('a0d468c85997ff7f94cbd8c3347b1d3a85e474ef857ec6648f2874427c39871f','7241c8e8973b6d2874d4e6dd9efe8bbfbd73ccf9a0e2a7079121157086e0dc64').replace("data['version']==369","data['version']==370").replace('==1576','==1575').replace("(b['publisher'] is None) == (i == 3167)","b['publisher'] is not None")
Path('scripts/review/metadata_371.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-371.csv',encoding='utf-8')))
count=len(rows);assert count==8
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/370_metadata.inc','sql/data/370_metadata.sql','sql/data/370_metadata_preview.sql','sql/data/370_metadata_undo.sql','scripts/tests/370_metadata.sql','scripts/tests/370_metadata_reject.sql','scripts/tests/370_metadata_publisher_reject.sql','scripts/tests/370_non_metadata.sql','scripts/bash/restore_370_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('370_metadata','371_metadata'),('370_non_metadata','371_non_metadata'),('expected_metadata_370','expected_metadata_371'),('undo370metadata','undo371metadata'),('370 metadata','371 metadata'),('editions-370','editions-371'),('test370metadata','test371metadata'),('e8810cc274027a447ed96b43f91074880d62f2bd38841f054d1e54f2b6b14a6f',sha),('2320-369','2320-370'),('PGPORT=55813','PGPORT=55823')]:s=s.replace(old,new)
 s=re.sub(r' <> 1\b',' <> '+str(count),s).replace('== 1 ]]','== '+str(count)+' ]]').replace('1 ISBN additions',f'{count} ISBN additions').replace(' <> 1575',' <> '+str(1575-count)).replace('(publisher IS NULL) IS DISTINCT FROM (book_id=3167)','publisher IS NULL').replace('book_id=3167','book_id='+first_id)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782225850172',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('370','371'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
