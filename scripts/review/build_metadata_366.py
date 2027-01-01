#!/usr/bin/env python3
"""Construct guarded checkpoint366 from archive365; preserve all other fields."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_365.py').read_text()
src=src.replace('isbn_decisions_365','isbn_decisions_366').replace('AJOUT_365','AJOUT_366').replace('checkpoint 363','checkpoint 365').replace('3871b126d5c41f4f5e8b35593fea595268873bfc074ead61c5d03894e94e7800','eddbc4b967d54fc6f2cf535f5bd55a3db27e99da7de025b4f672a7e954b001b2').replace("data['version']==363","data['version']==365").replace('==1584','==1583').replace('i == 2983','i in {1149,1321}')
Path('scripts/review/metadata_366.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-366.csv',encoding='utf-8')))
count=len(rows);assert count==2
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/365_metadata.inc','sql/data/365_metadata.sql','sql/data/365_metadata_preview.sql','sql/data/365_metadata_undo.sql','scripts/tests/365_metadata.sql','scripts/tests/365_metadata_reject.sql','scripts/tests/365_metadata_publisher_reject.sql','scripts/tests/365_non_metadata.sql','scripts/bash/restore_365_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('365_metadata','366_metadata'),('365_non_metadata','366_non_metadata'),('expected_metadata_365','expected_metadata_366'),('undo365metadata','undo366metadata'),('365 metadata','366 metadata'),('editions-365','editions-366'),('test365metadata','test366metadata'),('f3159c6cd102955676272d710b3c5dafcedf58762d09d141cb433bbd2d7182bc',sha),('2320-363','2320-365'),('PGPORT=55773','PGPORT=55783')]:s=s.replace(old,new)
 s=re.sub(r' <> 1\b',' <> '+str(count),s).replace('== 1 ]]','== '+str(count)+' ]]').replace('1 ISBN additions',f'{count} ISBN additions').replace(' <> 1583',' <> '+str(1583-count)).replace('book_id=2983','book_id=1149')
 if name.endswith('.inc'):
  s=s.replace('(book_id=1149)','(book_id IN (1149,1321))')
 if name.endswith('_reject.sql'):
  s=s.replace('9782842250904',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('365','366'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
