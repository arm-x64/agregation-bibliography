#!/usr/bin/env python3
"""Construct guarded checkpoint 358 ISBN migration from validated checkpoint357."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_357.py').read_text()
src=src.replace('isbn_decisions_357','isbn_decisions_358').replace('AJOUT_357','AJOUT_358').replace('locally derived checkpoint 356','locally derived checkpoint 357').replace('d8c30836746deb542afc4abc0b446e642af1f72b298e3ee500fa1f67a553102a','f122ff8b83db5ab9be0aef0b5dd9a75bcc8425862d0f2bc98db4c3ed27cd670b').replace("data['version']==356","data['version']==357").replace('==1603','==1600')
Path('scripts/review/metadata_358.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-358.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/357_metadata.inc','sql/data/357_metadata.sql','sql/data/357_metadata_preview.sql','sql/data/357_metadata_undo.sql','scripts/tests/357_metadata.sql','scripts/tests/357_metadata_reject.sql','scripts/tests/357_non_metadata.sql','scripts/bash/restore_357_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('357_metadata','358_metadata'),('357_non_metadata','358_non_metadata'),('expected_metadata_357','expected_metadata_358'),('undo357metadata','undo358metadata'),('357 metadata','358 metadata'),('editions-357','editions-358'),('test357metadata','test358metadata'),('bc701c86c52c46c524ab0568838868a6301e74703ef10ae4fe5686c92b6adc25',sha),('2320-356','2320-357'),('PGPORT=55703','PGPORT=55713')]:s=s.replace(old,new)
 s=re.sub(r' <> 3\b',' <> '+str(count),s).replace('== 3 ]]','== '+str(count)+' ]]').replace('3 ISBN additions',f'{count} ISBN additions').replace(' <> 1600',' <> '+str(1600-count))
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=2948','book_id='+first_id).replace('9782729825676',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith(".sh"):s=s.replace("[[ $status == "+str(count)+" ]]","[[ $status == 3 ]]")
 q=Path(name.replace('357','358'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
