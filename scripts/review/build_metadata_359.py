#!/usr/bin/env python3
"""Construct guarded checkpoint 359 ISBN migration from validated checkpoint358."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_358.py').read_text()
src=src.replace('isbn_decisions_358','isbn_decisions_359').replace('AJOUT_358','AJOUT_359').replace('locally derived checkpoint 357','locally derived checkpoint 358').replace('f122ff8b83db5ab9be0aef0b5dd9a75bcc8425862d0f2bc98db4c3ed27cd670b','770ef17b5ccaca14d1674701dd3b8adbed8369e8e08b5851700481a640579335').replace("data['version']==357","data['version']==358").replace('==1600','==1596')
Path('scripts/review/metadata_359.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-359.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/358_metadata.inc','sql/data/358_metadata.sql','sql/data/358_metadata_preview.sql','sql/data/358_metadata_undo.sql','scripts/tests/358_metadata.sql','scripts/tests/358_metadata_reject.sql','scripts/tests/358_non_metadata.sql','scripts/bash/restore_358_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('358_metadata','359_metadata'),('358_non_metadata','359_non_metadata'),('expected_metadata_358','expected_metadata_359'),('undo358metadata','undo359metadata'),('358 metadata','359 metadata'),('editions-358','editions-359'),('test358metadata','test359metadata'),('7a3c841c2cc34d2e24ef632c59d4718efc4972035278a8bdc000cd3e5b486338',sha),('2320-357','2320-358'),('PGPORT=55713','PGPORT=55723')]:s=s.replace(old,new)
 s=re.sub(r' <> 4\b',' <> '+str(count),s).replace('== 4 ]]','== '+str(count)+' ]]').replace('4 ISBN additions',f'{count} ISBN additions').replace(' <> 1596',' <> '+str(1596-count))
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=1087','book_id='+first_id).replace('9782807360822',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 q=Path(name.replace('358','359'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
