#!/usr/bin/env python3
"""Construct guarded checkpoint 362 ISBN migration from actual archive360; review361 is documentation only."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_360.py').read_text()
src=src.replace('isbn_decisions_360','isbn_decisions_362').replace('AJOUT_360','AJOUT_362').replace('locally derived checkpoint 359','verified checkpoint 360').replace('77840628455cd85f03d5dff4d7d8c93fe26e5eca428bd6614c46359f84ff83da','58733d072dad2bb2cec734bc5afdb78b3b50e7cb9b86f86a6d41d40da811c2ae').replace("data['version']==359","data['version']==360").replace('==1594','==1593')
Path('scripts/review/metadata_362.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-362.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/360_metadata.inc','sql/data/360_metadata.sql','sql/data/360_metadata_preview.sql','sql/data/360_metadata_undo.sql','scripts/tests/360_metadata.sql','scripts/tests/360_metadata_reject.sql','scripts/tests/360_non_metadata.sql','scripts/bash/restore_360_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('360_metadata','362_metadata'),('360_non_metadata','362_non_metadata'),('expected_metadata_360','expected_metadata_362'),('undo360metadata','undo362metadata'),('360 metadata','362 metadata'),('editions-360','editions-362'),('test360metadata','test362metadata'),('38dbf5612aa4d0855249b54025321984fff61728c6dea9b5f45a97d24c23353c',sha),('2320-359','2320-360'),('PGPORT=55733','PGPORT=55753')]:s=s.replace(old,new)
 s=re.sub(r' <> 1\b',' <> '+str(count),s).replace('== 1 ]]','== '+str(count)+' ]]').replace('1 ISBN additions',f'{count} ISBN additions').replace(' <> 1593',' <> '+str(1593-count))
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=3156','book_id='+first_id).replace('9780201853933',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('360','362'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
