#!/usr/bin/env python3
"""Build exact reversible metadata migration 375 from verified published 374."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_374.py').read_text()
src=src.replace('isbn_decisions_374','isbn_decisions_375').replace('AJOUT_374','AJOUT_375').replace('checkpoint 373','checkpoint 374').replace('6b7ff6efaf859097bb43dffa4aecdd87395bb2085676e759530404e939029092','39b989c949bec1288951d1cfa0b39a88b2cf1af7ea8045c87cea6452d6ad0dfb').replace("data['version']==373","data['version']==374").replace('==1558','==1548').replace("        assert b['publisher'] is not None\n","")
Path('scripts/review/metadata_375.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-375.csv',encoding='utf-8')))
count=len(rows);assert count==7
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/374_metadata.inc','sql/data/374_metadata.sql','sql/data/374_metadata_preview.sql','sql/data/374_metadata_undo.sql','scripts/tests/374_metadata.sql','scripts/tests/374_metadata_reject.sql','scripts/tests/374_metadata_publisher_reject.sql','scripts/tests/374_non_metadata.sql','scripts/bash/restore_374_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
nullid=next(r['book_id'] for r in rows if not r['publisher'])
for name in files:
 s=Path(name).read_text()
 for old,new in [('374_metadata','375_metadata'),('374_non_metadata','375_non_metadata'),('expected_metadata_374','expected_metadata_375'),('undo374metadata','undo375metadata'),('374 metadata','375 metadata'),('editions-374','editions-375'),('test374metadata','test375metadata'),('7488d064f54029f4e43f41f93131bc67019d6def253039f5a725c764eb7de3dc',sha),('2320-373','2320-374'),('PGPORT=55853','PGPORT=55863')]:s=s.replace(old,new)
 s=re.sub(r' <> 10\b',' <> '+str(count),s).replace('== 10 ]]','== '+str(count)+' ]]').replace('10 ISBN additions',f'{count} ISBN additions').replace(' <> 1548',' <> '+str(1548-count)).replace('book_id=200','book_id='+first_id)
 # Exact null publisher count remains guarded; EXCEPT compares NULL equality.
 s=s.replace('OR EXISTS (SELECT 1 FROM pg_temp.metadata_342 WHERE publisher IS NULL)',f'OR (SELECT count(*) FROM pg_temp.metadata_342 WHERE publisher IS NULL) <> {sum(not r["publisher"] for r in rows)}')
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782841800100',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('_publisher_reject.sql'):s=s.replace('book_id='+first_id,'book_id='+nullid)
 q=Path(name.replace('374','375'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
