#!/usr/bin/env python3
import csv,hashlib,sys,re
from pathlib import Path
oldsha='5f340df49783653cffe4887862e80f331c1a9df212431613a2dc53dc3269233b'; newsha='c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70'
s=Path('scripts/review/metadata_382.py').read_text().replace('isbn_decisions_382','isbn_decisions_383').replace('AJOUT_382','AJOUT_383').replace('checkpoint 381','checkpoint 382').replace(oldsha,newsha).replace("data['version']==381","data['version']==382").replace('==1528','==1527');Path('scripts/review/metadata_383.py').write_text(s)
s=Path('scripts/review/isbn_queue_382.py').read_text().replace(oldsha,newsha).replace('isbn-queue-382.csv','isbn-queue-383.csv').replace('isbn-queue-381.csv','isbn-queue-382.csv').replace('isbn-review-382.csv','isbn-review-383.csv').replace('isbn_decisions_382','isbn_decisions_383').replace('AJOUT_382','AJOUT_383').replace("data['version']==381","data['version']==382").replace('==1528','==1527').replace('checkpoint=382','checkpoint=383');Path('scripts/review/isbn_queue_383.py').write_text(s)
s=Path('scripts/review/check_isbn_382_queue.py').read_text().replace('(381,382)','(382,383)').replace('isbn-review-382.csv','isbn-review-383.csv').replace('{1306}','{1300}').replace('AJOUT_382','AJOUT_383').replace("=='382'","=='383'").replace('==1527','==1526').replace('382 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1527 HOLD.','383 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1526 HOLD.');Path('scripts/review/check_isbn_383_queue.py').write_text(s)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-383.csv')));count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/382_metadata.inc','sql/data/382_metadata.sql','sql/data/382_metadata_preview.sql','sql/data/382_metadata_undo.sql','scripts/tests/382_metadata.sql','scripts/tests/382_metadata_reject.sql','scripts/tests/382_metadata_publisher_reject.sql','scripts/tests/382_non_metadata.sql','scripts/bash/restore_382_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('382_metadata','383_metadata'),('382_non_metadata','383_non_metadata'),('undo382metadata','undo383metadata'),('382 metadata','383 metadata'),('editions-382','editions-383'),('test382metadata','test383metadata'),('0bf3b8eabd16b9622a4f98ae9110a61454593d6f734fb66847dd931d9eef26ff',sha),('2320-381','2320-382'),('PGPORT=55933','PGPORT=55943'),('book_id=1306','book_id='+first_id)]:s=s.replace(old,new)
 s=s.replace(' <> 1527',' <> 1526')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782711722327',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('_publisher_reject.sql'):s=s.replace("SET publisher='Dunod'","SET publisher='Vuibert'")
 q=Path(name.replace('382','383'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
