#!/usr/bin/env python3
"""Construct guarded 372 metadata from actual archive371 and selected A2/B2 findings."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_371.py').read_text()
src=src.replace('isbn_decisions_371','isbn_decisions_372').replace('AJOUT_371','AJOUT_372').replace('checkpoint 370','checkpoint 371').replace('7241c8e8973b6d2874d4e6dd9efe8bbfbd73ccf9a0e2a7079121157086e0dc64','9ab528e1aaa66cc19c5425dc42c91fcb70e4e824e12c0d29558742f7d97fcc79').replace("data['version']==370","data['version']==371").replace('==1575','==1567')
Path('scripts/review/metadata_372.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-372.csv',encoding='utf-8')))
count=len(rows);assert count==5
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/371_metadata.inc','sql/data/371_metadata.sql','sql/data/371_metadata_preview.sql','sql/data/371_metadata_undo.sql','scripts/tests/371_metadata.sql','scripts/tests/371_metadata_reject.sql','scripts/tests/371_metadata_publisher_reject.sql','scripts/tests/371_non_metadata.sql','scripts/bash/restore_371_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('371_metadata','372_metadata'),('371_non_metadata','372_non_metadata'),('expected_metadata_371','expected_metadata_372'),('undo371metadata','undo372metadata'),('371 metadata','372 metadata'),('editions-371','editions-372'),('test371metadata','test372metadata'),('4efb590bbf058c71affbd38aa882c27e07518e81595031d72c6e0f843f4834a9',sha),('2320-370','2320-371'),('PGPORT=55823','PGPORT=55833')]:s=s.replace(old,new)
 s=re.sub(r' <> 8\b',' <> '+str(count),s).replace('== 8 ]]','== '+str(count)+' ]]').replace('8 ISBN additions',f'{count} ISBN additions').replace(' <> 1567',' <> '+str(1567-count)).replace('book_id=228','book_id='+first_id)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782200210632',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('371','372'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
