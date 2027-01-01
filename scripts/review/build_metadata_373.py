#!/usr/bin/env python3
"""Construct guarded 373 metadata from actual archive372 and selected A3/B3 findings."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_372.py').read_text()
src=src.replace('isbn_decisions_372','isbn_decisions_373').replace('AJOUT_372','AJOUT_373').replace('checkpoint 371','checkpoint 372').replace('9ab528e1aaa66cc19c5425dc42c91fcb70e4e824e12c0d29558742f7d97fcc79','101e2a3d5fc4b43c393fc2d479f23fddcf5d61dac19f475230c79811ba368d26').replace("data['version']==371","data['version']==372").replace('==1567','==1562')
Path('scripts/review/metadata_373.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-373.csv',encoding='utf-8')))
count=len(rows);assert count==4
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/372_metadata.inc','sql/data/372_metadata.sql','sql/data/372_metadata_preview.sql','sql/data/372_metadata_undo.sql','scripts/tests/372_metadata.sql','scripts/tests/372_metadata_reject.sql','scripts/tests/372_metadata_publisher_reject.sql','scripts/tests/372_non_metadata.sql','scripts/bash/restore_372_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('372_metadata','373_metadata'),('372_non_metadata','373_non_metadata'),('expected_metadata_372','expected_metadata_373'),('undo372metadata','undo373metadata'),('372 metadata','373 metadata'),('editions-372','editions-373'),('test372metadata','test373metadata'),('7458f1072d3771e2be58fca84fd40e030d329a408b8e2cde170a95eef86696a6',sha),('2320-371','2320-372'),('PGPORT=55833','PGPORT=55843')]:s=s.replace(old,new)
 s=re.sub(r' <> 5\b',' <> '+str(count),s).replace('== 5 ]]','== '+str(count)+' ]]').replace('5 ISBN additions',f'{count} ISBN additions').replace(' <> 1562',' <> '+str(1562-count)).replace('book_id=971','book_id='+first_id)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782100744763',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('372','373'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
