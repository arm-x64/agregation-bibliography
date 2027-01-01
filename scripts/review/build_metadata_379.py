#!/usr/bin/env python3
"""Build exact reversible metadata migration 379 from verified 378."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_378.py').read_text()
src=src.replace('isbn_decisions_378','isbn_decisions_379').replace('AJOUT_378','AJOUT_379').replace('checkpoint 377','checkpoint 378').replace('20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681','ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3').replace("data['version']==377","data['version']==378").replace('==1536','==1535')
Path('scripts/review/metadata_379.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-379.csv',encoding='utf-8')))
count=len(rows);assert count==2
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/378_metadata.inc','sql/data/378_metadata.sql','sql/data/378_metadata_preview.sql','sql/data/378_metadata_undo.sql','scripts/tests/378_metadata.sql','scripts/tests/378_metadata_reject.sql','scripts/tests/378_metadata_publisher_reject.sql','scripts/tests/378_non_metadata.sql','scripts/bash/restore_378_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('378_metadata','379_metadata'),('378_non_metadata','379_non_metadata'),('undo378metadata','undo379metadata'),('378 metadata','379 metadata'),('editions-378','editions-379'),('test378metadata','test379metadata'),('e63ad0e43f2a2ccf75bc5dc8d74a8402b9fd5ea9782224bd694a60dc8086c85a',sha),('2320-377','2320-378'),('PGPORT=55893','PGPORT=55903'),('book_id=318','book_id='+first_id)]:s=s.replace(old,new)
 s=re.sub(r' <> 1\b',' <> '+str(count),s).replace('1 ISBN additions',f'{count} ISBN additions').replace(' <> 1535',' <> '+str(1535-count))
 s=s.replace('[[ $(wc -l < "$out/applied.txt") == 1 ]]','[[ $(wc -l < "$out/applied.txt") == 2 ]]')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9781492940685',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('_publisher_reject.sql'):s=s.replace("SET publisher='Cassini'","SET publisher='Dunod'")
 q=Path(name.replace('378','379'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
