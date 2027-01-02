#!/usr/bin/env python3
import csv,hashlib,sys,re
from pathlib import Path
oldsha='c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70'; newsha='0506b24fc4f41c715b39d0a48e448cd4079515e69355b32ca4a06e1a838327db'
s=Path('scripts/review/metadata_383.py').read_text().replace('isbn_decisions_383','isbn_decisions_384').replace('AJOUT_383','AJOUT_384').replace('checkpoint 382','checkpoint 383').replace(oldsha,newsha).replace("data['version']==382","data['version']==383").replace('==1527','==1526');Path('scripts/review/metadata_384.py').write_text(s)
s=Path('scripts/review/isbn_queue_383.py').read_text().replace(oldsha,newsha).replace('isbn-queue-383.csv','isbn-queue-384.csv').replace('isbn-queue-382.csv','isbn-queue-383.csv').replace('isbn-review-383.csv','isbn-review-384.csv').replace('isbn_decisions_383','isbn_decisions_384').replace('AJOUT_383','AJOUT_384').replace("data['version']==382","data['version']==383").replace('==1527','==1526').replace('checkpoint=383','checkpoint=384');Path('scripts/review/isbn_queue_384.py').write_text(s)
s=Path('scripts/review/check_isbn_383_queue.py').read_text().replace('(382,383)','(383,384)').replace('isbn-review-383.csv','isbn-review-384.csv').replace('{1300}','{1162}').replace('AJOUT_383','AJOUT_384').replace("=='383'","=='384'").replace('==1526','==1525').replace('383 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1526 HOLD.','384 queue: 1 targeted HOLD→ADD, 1716 unchanged, 1525 HOLD.');Path('scripts/review/check_isbn_384_queue.py').write_text(s)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-384.csv')));count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/383_metadata.inc','sql/data/383_metadata.sql','sql/data/383_metadata_preview.sql','sql/data/383_metadata_undo.sql','scripts/tests/383_metadata.sql','scripts/tests/383_metadata_reject.sql','scripts/tests/383_metadata_publisher_reject.sql','scripts/tests/383_non_metadata.sql','scripts/bash/restore_383_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('383_metadata','384_metadata'),('383_non_metadata','384_non_metadata'),('undo383metadata','undo384metadata'),('383 metadata','384 metadata'),('editions-383','editions-384'),('test383metadata','test384metadata'),('2637ac4d66d0d935764ab9ed8933982e94a0f7e2d83f8d8ed8def4bc4d4066dd',sha),('2320-382','2320-383'),('PGPORT=55943','PGPORT=55953'),('book_id=1300','book_id='+first_id)]:s=s.replace(old,new)
 s=s.replace(' <> 1526',' <> 1525')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782100496143',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('383','384'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
