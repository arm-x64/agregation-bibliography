#!/usr/bin/env python3
import csv,hashlib,sys,re
from pathlib import Path
oldsha='89cd8680bd4fd3e6d5b00ed639446af9db9297e79a3b5c98881785d88ee096a9'; newsha='5f340df49783653cffe4887862e80f331c1a9df212431613a2dc53dc3269233b'
s=Path('scripts/review/metadata_381.py').read_text().replace('isbn_decisions_381','isbn_decisions_382').replace('AJOUT_381','AJOUT_382').replace('checkpoint 380','checkpoint 381').replace(oldsha,newsha).replace("data['version']==380","data['version']==381").replace('==1529','==1528');Path('scripts/review/metadata_382.py').write_text(s)
s=Path('scripts/review/isbn_queue_381.py').read_text().replace(oldsha,newsha).replace('isbn-queue-381.csv','isbn-queue-382.csv').replace('isbn-queue-380.csv','isbn-queue-381.csv').replace('isbn-review-381.csv','isbn-review-382.csv').replace('isbn_decisions_381','isbn_decisions_382').replace('AJOUT_381','AJOUT_382').replace("data['version']==380","data['version']==381").replace('==1529','==1528').replace('checkpoint=381','checkpoint=382');Path('scripts/review/isbn_queue_382.py').write_text(s)
s=Path('scripts/review/check_isbn_381_queue.py').read_text().replace('(380,381)','(381,382)').replace('isbn-review-381.csv','isbn-review-382.csv').replace('{2224}','{1306}').replace('AJOUT_381','AJOUT_382').replace("=='381'","=='382'").replace('==1528','==1527').replace('381 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1528 HOLD.','382 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1527 HOLD.');Path('scripts/review/check_isbn_382_queue.py').write_text(s)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-382.csv')));count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/381_metadata.inc','sql/data/381_metadata.sql','sql/data/381_metadata_preview.sql','sql/data/381_metadata_undo.sql','scripts/tests/381_metadata.sql','scripts/tests/381_metadata_reject.sql','scripts/tests/381_metadata_publisher_reject.sql','scripts/tests/381_non_metadata.sql','scripts/bash/restore_381_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('381_metadata','382_metadata'),('381_non_metadata','382_non_metadata'),('undo381metadata','undo382metadata'),('381 metadata','382 metadata'),('editions-381','editions-382'),('test381metadata','test382metadata'),('aa89fa10d9f8cada63a58603184017f6e34a54db6d835137790d88bee3168928',sha),('2320-380','2320-381'),('PGPORT=55923','PGPORT=55933'),('book_id=2224','book_id='+first_id)]:s=s.replace(old,new)
 s=s.replace(' <> 1528',' <> 1527')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782705664251',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('381','382'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
