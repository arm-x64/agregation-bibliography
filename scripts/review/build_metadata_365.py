#!/usr/bin/env python3
"""Construct guarded checkpoint365 from archive363; review364 documentation-only."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_363.py').read_text()
src=src.replace('isbn_decisions_363','isbn_decisions_365').replace('AJOUT_363','AJOUT_365').replace('locally derived checkpoint 362','verified checkpoint 363').replace('338267461abf33476ff5b2e2149248d5519d3f022c99e605e92c8dda99dade99','3871b126d5c41f4f5e8b35593fea595268873bfc074ead61c5d03894e94e7800').replace("data['version']==362","data['version']==363").replace('==1588','==1584').replace('i == 400','i == 2983')
Path('scripts/review/metadata_365.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-365.csv',encoding='utf-8')))
count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/363_metadata.inc','sql/data/363_metadata.sql','sql/data/363_metadata_preview.sql','sql/data/363_metadata_undo.sql','scripts/tests/363_metadata.sql','scripts/tests/363_metadata_reject.sql','scripts/tests/363_metadata_publisher_reject.sql','scripts/tests/363_non_metadata.sql','scripts/bash/restore_363_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('363_metadata','365_metadata'),('363_non_metadata','365_non_metadata'),('expected_metadata_363','expected_metadata_365'),('undo363metadata','undo365metadata'),('363 metadata','365 metadata'),('editions-363','editions-365'),('test363metadata','test365metadata'),('501f675d628bcf4f839fc693861656ee3744da71781abf748455280f1bd3ffef',sha),('2320-362','2320-363'),('PGPORT=55763','PGPORT=55773')]:s=s.replace(old,new)
 s=re.sub(r' <> 4\b',' <> '+str(count),s).replace('== 4 ]]','== '+str(count)+' ]]').replace('4 ISBN additions',f'{count} ISBN additions').replace(' <> 1584',' <> '+str(1584-count)).replace('book_id=400','book_id=2983')
 if name.endswith('_reject.sql'):
  s=s.replace('9782842252465',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('363','365'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
