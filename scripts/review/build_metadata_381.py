#!/usr/bin/env python3
import csv,hashlib,sys,re
from pathlib import Path
oldsha='22ff5a82d3a45c6a639dd242fc678b16da33f6223f104f5c68c68af61cf69207'; newsha='89cd8680bd4fd3e6d5b00ed639446af9db9297e79a3b5c98881785d88ee096a9'
s=Path('scripts/review/metadata_380.py').read_text().replace('isbn_decisions_380','isbn_decisions_381').replace('AJOUT_380','AJOUT_381').replace('checkpoint 379','checkpoint 380').replace(oldsha,newsha).replace("data['version']==379","data['version']==380").replace('==1533','==1529');Path('scripts/review/metadata_381.py').write_text(s)
s=Path('scripts/review/isbn_queue_380.py').read_text().replace(oldsha,newsha).replace('isbn-queue-380.csv','isbn-queue-381.csv').replace('isbn-queue-379.csv','isbn-queue-380.csv').replace('isbn-review-380.csv','isbn-review-381.csv').replace('isbn_decisions_380','isbn_decisions_381').replace('AJOUT_380','AJOUT_381').replace("data['version']==379","data['version']==380").replace('==1533','==1529').replace('len(REVIEWED)==4','len(REVIEWED)==1').replace('checkpoint=380','checkpoint=381');Path('scripts/review/isbn_queue_381.py').write_text(s)
s=Path('scripts/review/check_isbn_380_queue.py').read_text().replace('(379,380)','(380,381)').replace('isbn-review-380.csv','isbn-review-381.csv').replace('{188,2493,2505,2513}','{2224}').replace('AJOUT_380','AJOUT_381').replace("=='380'","=='381'").replace('==1529','==1528').replace('380 queue: 4 targeted HOLD→ADD, 1713 unchanged, 1529 HOLD.','381 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1528 HOLD.');Path('scripts/review/check_isbn_381_queue.py').write_text(s)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-381.csv')));count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/380_metadata.inc','sql/data/380_metadata.sql','sql/data/380_metadata_preview.sql','sql/data/380_metadata_undo.sql','scripts/tests/380_metadata.sql','scripts/tests/380_metadata_reject.sql','scripts/tests/380_metadata_publisher_reject.sql','scripts/tests/380_non_metadata.sql','scripts/bash/restore_380_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('380_metadata','381_metadata'),('380_non_metadata','381_non_metadata'),('undo380metadata','undo381metadata'),('380 metadata','381 metadata'),('editions-380','editions-381'),('test380metadata','test381metadata'),('e60b725ca4675d22e6bf801ceda188619fca9d75833acc16ab313519883661f2',sha),('2320-379','2320-380'),('PGPORT=55913','PGPORT=55923'),('book_id=188','book_id='+first_id)]:s=s.replace(old,new)
 s=re.sub(r' <> 4\b',' <> '+str(count),s).replace('4 ISBN additions',f'{count} ISBN additions').replace(' <> 1529',' <> '+str(1529-count))
 s=s.replace('[[ $(wc -l < "$out/applied.txt") == 4 ]]','[[ $(wc -l < "$out/applied.txt") == 1 ]]')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782311014006',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('380','381'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
