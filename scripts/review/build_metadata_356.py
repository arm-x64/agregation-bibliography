#!/usr/bin/env python3
"""Construct guarded checkpoint 356 ISBN migration from validated checkpoint355."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_355.py').read_text()
src=src.replace('isbn_decisions_355','isbn_decisions_356').replace('AJOUT_355','AJOUT_356').replace('locally derived checkpoint 354','locally derived checkpoint 355').replace('785f3f1faa2a47b3709638f0e420bdfc40fe235360220dfcd188b3f116143bb6','5aff9158938de3688436d42e3ee1fb440fe881cdd8d53e265d583352916408cc').replace("data['version']==354","data['version']==355").replace('==1609','==1606')
Path('scripts/review/metadata_356.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-356.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/355_metadata.inc','sql/data/355_metadata.sql','sql/data/355_metadata_preview.sql','sql/data/355_metadata_undo.sql','scripts/tests/355_metadata.sql','scripts/tests/355_metadata_reject.sql','scripts/tests/355_non_metadata.sql','scripts/bash/restore_355_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('355_metadata','356_metadata'),('355_non_metadata','356_non_metadata'),('expected_metadata_355','expected_metadata_356'),('undo355metadata','undo356metadata'),('355 metadata','356 metadata'),('editions-355','editions-356'),('test355metadata','test356metadata'),('0bcce4a11c5534766f3200b73f233eb5bd1b92f2839b7cb3591eb25426c501bd',sha),('2320-354','2320-355'),('PGPORT=55683','PGPORT=55693')]:s=s.replace(old,new)
 s=re.sub(r' <> 3\b',' <> '+str(count),s).replace('== 3 ]]','== '+str(count)+' ]]').replace('3 ISBN additions',f'{count} ISBN additions').replace(' <> 1606',' <> '+str(1606-count))
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=1883','book_id='+first_id).replace('9782744076527',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('355','356'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
