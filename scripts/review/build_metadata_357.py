#!/usr/bin/env python3
"""Construct guarded checkpoint 357 ISBN migration from validated checkpoint356."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_356.py').read_text()
src=src.replace('isbn_decisions_356','isbn_decisions_357').replace('AJOUT_356','AJOUT_357').replace('locally derived checkpoint 355','locally derived checkpoint 356').replace('5aff9158938de3688436d42e3ee1fb440fe881cdd8d53e265d583352916408cc','d8c30836746deb542afc4abc0b446e642af1f72b298e3ee500fa1f67a553102a').replace("data['version']==355","data['version']==356").replace('==1606','==1603')
Path('scripts/review/metadata_357.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-357.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/356_metadata.inc','sql/data/356_metadata.sql','sql/data/356_metadata_preview.sql','sql/data/356_metadata_undo.sql','scripts/tests/356_metadata.sql','scripts/tests/356_metadata_reject.sql','scripts/tests/356_non_metadata.sql','scripts/bash/restore_356_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('356_metadata','357_metadata'),('356_non_metadata','357_non_metadata'),('expected_metadata_356','expected_metadata_357'),('undo356metadata','undo357metadata'),('356 metadata','357 metadata'),('editions-356','editions-357'),('test356metadata','test357metadata'),('7e05ba08baefa7268fc561b277c129a0acdcb92adc185f81372e2a2afb73e7f1',sha),('2320-355','2320-356'),('PGPORT=55693','PGPORT=55703')]:s=s.replace(old,new)
 s=re.sub(r' <> 3\b',' <> '+str(count),s).replace('== 3 ]]','== '+str(count)+' ]]').replace('3 ISBN additions',f'{count} ISBN additions').replace(' <> 1603',' <> '+str(1603-count))
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=2268','book_id='+first_id).replace('9782729819408',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('356','357'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
