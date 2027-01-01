#!/usr/bin/env python3
"""Build exact 380 reversible metadata files, preserving 379 files."""
import csv,hashlib,sys,re
from pathlib import Path
oldsha='ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3'; newsha='22ff5a82d3a45c6a639dd242fc678b16da33f6223f104f5c68c68af61cf69207'
s=Path('scripts/review/metadata_379.py').read_text().replace('isbn_decisions_379','isbn_decisions_380').replace('AJOUT_379','AJOUT_380').replace('checkpoint 378','checkpoint 379').replace(oldsha,newsha).replace("data['version']==378","data['version']==379").replace('==1535','==1533');Path('scripts/review/metadata_380.py').write_text(s)
s=Path('scripts/review/isbn_queue_379.py').read_text().replace(oldsha,newsha).replace('isbn-queue-379.csv','isbn-queue-380.csv').replace('isbn-queue-378.csv','isbn-queue-379.csv').replace('isbn-review-379.csv','isbn-review-380.csv').replace('isbn_decisions_379','isbn_decisions_380').replace('AJOUT_379','AJOUT_380').replace("data['version']==378","data['version']==379").replace('==1535','==1533').replace('len(REVIEWED)==2','len(REVIEWED)==4').replace('checkpoint=379','checkpoint=380');Path('scripts/review/isbn_queue_380.py').write_text(s)
s=Path('scripts/review/check_isbn_379_queue.py').read_text().replace('(378,379)','(379,380)').replace('isbn-review-379.csv','isbn-review-380.csv').replace('{2199,2203}','{188,2493,2505,2513}').replace('AJOUT_379','AJOUT_380').replace("=='379'","=='380'").replace('==1533','==1529').replace('379 queue: 2 targeted HOLD→ADD, 1715 unchanged, 1533 HOLD.','380 queue: 4 targeted HOLD→ADD, 1713 unchanged, 1529 HOLD.');Path('scripts/review/check_isbn_380_queue.py').write_text(s)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-380.csv')));count=len(rows);assert count==4
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/379_metadata.inc','sql/data/379_metadata.sql','sql/data/379_metadata_preview.sql','sql/data/379_metadata_undo.sql','scripts/tests/379_metadata.sql','scripts/tests/379_metadata_reject.sql','scripts/tests/379_metadata_publisher_reject.sql','scripts/tests/379_non_metadata.sql','scripts/bash/restore_379_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('379_metadata','380_metadata'),('379_non_metadata','380_non_metadata'),('undo379metadata','undo380metadata'),('379 metadata','380 metadata'),('editions-379','editions-380'),('test379metadata','test380metadata'),('f3966a1c9cd8361124024bafc7ab03cb7740ab369946b62ae51fbee7900066af',sha),('2320-378','2320-379'),('PGPORT=55903','PGPORT=55913'),('book_id=2199','book_id='+first_id)]:s=s.replace(old,new)
 s=re.sub(r' <> 2\b',' <> '+str(count),s).replace('2 ISBN additions',f'{count} ISBN additions').replace(' <> 1533',' <> '+str(1533-count))
 s=s.replace('[[ $(wc -l < "$out/applied.txt") == 2 ]]','[[ $(wc -l < "$out/applied.txt") == 4 ]]')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782842251673',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('379','380'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
