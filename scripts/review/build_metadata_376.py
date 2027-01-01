#!/usr/bin/env python3
"""Build exact reversible metadata migration 376 from verified 375 base."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_375.py').read_text()
src=src.replace('isbn_decisions_375','isbn_decisions_376').replace('AJOUT_375','AJOUT_376').replace('checkpoint 374','checkpoint 375').replace('39b989c949bec1288951d1cfa0b39a88b2cf1af7ea8045c87cea6452d6ad0dfb','986111f4553f8150ad1903817054d28eacdd15b8966f0a4111c341e98af44f55').replace("data['version']==374","data['version']==375").replace('==1548','==1541')
Path('scripts/review/metadata_376.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-376.csv',encoding='utf-8')))
count=len(rows);assert count==3
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/375_metadata.inc','sql/data/375_metadata.sql','sql/data/375_metadata_preview.sql','sql/data/375_metadata_undo.sql','scripts/tests/375_metadata.sql','scripts/tests/375_metadata_reject.sql','scripts/tests/375_metadata_publisher_reject.sql','scripts/tests/375_non_metadata.sql','scripts/bash/restore_375_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn'];isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
nullid=next(r['book_id'] for r in rows if not r['publisher'])
for name in files:
 s=Path(name).read_text()
 for old,new in [('375_metadata','376_metadata'),('375_non_metadata','376_non_metadata'),('undo375metadata','undo376metadata'),('375 metadata','376 metadata'),('editions-375','editions-376'),('test375metadata','test376metadata'),('57eb9a53582302eaa2a2dbb9d8a2066e98a62d0f86cb4d32f9a0618e40ed4822',sha),('2320-374','2320-375'),('PGPORT=55863','PGPORT=55873'),('book_id=133','book_id='+first_id)]:s=s.replace(old,new)
 s=re.sub(r' <> 7\b',' <> '+str(count),s).replace('== 7 ]]','== '+str(count)+' ]]').replace('7 ISBN additions',f'{count} ISBN additions').replace(' <> 1541',' <> '+str(1541-count))
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782287597015',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('_publisher_reject.sql'):s=s.replace('book_id=272','book_id='+nullid)
 q=Path(name.replace('375','376'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
