#!/usr/bin/env python3
"""Construct guarded 374 metadata from actual archive373 and selected A4/B4 findings."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_373.py').read_text()
src=src.replace('isbn_decisions_373','isbn_decisions_374').replace('AJOUT_373','AJOUT_374').replace('checkpoint 372','checkpoint 373').replace('101e2a3d5fc4b43c393fc2d479f23fddcf5d61dac19f475230c79811ba368d26','6b7ff6efaf859097bb43dffa4aecdd87395bb2085676e759530404e939029092').replace("data['version']==372","data['version']==373").replace('==1562','==1558')
Path('scripts/review/metadata_374.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-374.csv',encoding='utf-8')))
count=len(rows);assert count==10
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/373_metadata.inc','sql/data/373_metadata.sql','sql/data/373_metadata_preview.sql','sql/data/373_metadata_undo.sql','scripts/tests/373_metadata.sql','scripts/tests/373_metadata_reject.sql','scripts/tests/373_metadata_publisher_reject.sql','scripts/tests/373_non_metadata.sql','scripts/bash/restore_373_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('373_metadata','374_metadata'),('373_non_metadata','374_non_metadata'),('expected_metadata_373','expected_metadata_374'),('undo373metadata','undo374metadata'),('373 metadata','374 metadata'),('editions-373','editions-374'),('test373metadata','test374metadata'),('b09052664be6dd875e2b5745a706724ed3d516d877a9b890f529f1d54f5fea1a',sha),('2320-372','2320-373'),('PGPORT=55843','PGPORT=55853')]:s=s.replace(old,new)
 s=re.sub(r' <> 4\b',' <> '+str(count),s).replace('== 4 ]]','== '+str(count)+' ]]').replace('4 ISBN additions',f'{count} ISBN additions').replace(' <> 1558',' <> '+str(1558-count)).replace('book_id=1090','book_id='+first_id)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782340097995',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('373','374'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
