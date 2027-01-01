#!/usr/bin/env python3
"""Construct guarded checkpoint 360 ISBN migration from validated checkpoint359."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_359.py').read_text()
src=src.replace('isbn_decisions_359','isbn_decisions_360').replace('AJOUT_359','AJOUT_360').replace('locally derived checkpoint 358','locally derived checkpoint 359').replace('770ef17b5ccaca14d1674701dd3b8adbed8369e8e08b5851700481a640579335','77840628455cd85f03d5dff4d7d8c93fe26e5eca428bd6614c46359f84ff83da').replace("data['version']==358","data['version']==359").replace('==1596','==1594')
Path('scripts/review/metadata_360.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-360.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/359_metadata.inc','sql/data/359_metadata.sql','sql/data/359_metadata_preview.sql','sql/data/359_metadata_undo.sql','scripts/tests/359_metadata.sql','scripts/tests/359_metadata_reject.sql','scripts/tests/359_non_metadata.sql','scripts/bash/restore_359_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('359_metadata','360_metadata'),('359_non_metadata','360_non_metadata'),('expected_metadata_359','expected_metadata_360'),('undo359metadata','undo360metadata'),('359 metadata','360 metadata'),('editions-359','editions-360'),('test359metadata','test360metadata'),('c1611cbed2039d15274fa2985ad414308a63369a0f0fcf628a20d8506a3360fc',sha),('2320-358','2320-359'),('PGPORT=55723','PGPORT=55733')]:s=s.replace(old,new)
 s=re.sub(r' <> 2\b',' <> '+str(count),s).replace('== 2 ]]','== '+str(count)+' ]]').replace('2 ISBN additions',f'{count} ISBN additions').replace(' <> 1594',' <> '+str(1594-count))
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=1993','book_id='+first_id).replace('9782807315624',isbn)
  s=s.replace("SET publication_year=2005","SET publication_year=COALESCE(publication_year,2004)+1")
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('359','360'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
