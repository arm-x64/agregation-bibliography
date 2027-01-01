#!/usr/bin/env python3
"""Build exact reversible metadata migration 377 from verified 376 base."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_376.py').read_text()
src=src.replace('isbn_decisions_376','isbn_decisions_377').replace('AJOUT_376','AJOUT_377').replace('checkpoint 375','checkpoint 376').replace('986111f4553f8150ad1903817054d28eacdd15b8966f0a4111c341e98af44f55','d249fbaf7d9fa227233e23d6764a9984743ba055b1928099b96034e8ddae6e24').replace("data['version']==375","data['version']==376").replace('==1541','==1538')
Path('scripts/review/metadata_377.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-377.csv',encoding='utf-8')))
count=len(rows);assert count==2
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/376_metadata.inc','sql/data/376_metadata.sql','sql/data/376_metadata_preview.sql','sql/data/376_metadata_undo.sql','scripts/tests/376_metadata.sql','scripts/tests/376_metadata_reject.sql','scripts/tests/376_metadata_publisher_reject.sql','scripts/tests/376_non_metadata.sql','scripts/bash/restore_376_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn'];isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
nullid=next(r['book_id'] for r in rows if not r['publisher'])
for name in files:
 s=Path(name).read_text()
 for old,new in [('376_metadata','377_metadata'),('376_non_metadata','377_non_metadata'),('undo376metadata','undo377metadata'),('376 metadata','377 metadata'),('editions-376','editions-377'),('test376metadata','test377metadata'),('a41ba0852dc9056363f28ef4e8b0cc6e0646f38aa47501b7cd032d7470cba069',sha),('2320-375','2320-376'),('PGPORT=55873','PGPORT=55883'),('book_id=263','book_id='+first_id)]:s=s.replace(old,new)
 s=re.sub(r' <> 3\b',' <> '+str(count),s).replace('== 3 ]]]','== '+str(count)+' ]]]').replace('3 ISBN additions',f'{count} ISBN additions').replace(' <> 1538',' <> '+str(1538-count))
 s=s.replace('[[ $(wc -l < "$out/applied.txt") == 3 ]]','[[ $(wc -l < "$out/applied.txt") == 2 ]]')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9781523266319',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('_publisher_reject.sql'):s=s.replace('book_id='+first_id,'book_id='+nullid)
 q=Path(name.replace('376','377'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
