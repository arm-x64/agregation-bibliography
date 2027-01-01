#!/usr/bin/env python3
"""Build exact reversible metadata migration 378 from verified 377 base."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_377.py').read_text()
src=src.replace('isbn_decisions_377','isbn_decisions_378').replace('AJOUT_377','AJOUT_378').replace('checkpoint 376','checkpoint 377').replace('d249fbaf7d9fa227233e23d6764a9984743ba055b1928099b96034e8ddae6e24','20debbe5da980dd43b411a0e98bc956c4fc10a8cfc126beaad35085f33329681').replace("data['version']==376","data['version']==377").replace('==1538','==1536')
Path('scripts/review/metadata_378.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-378.csv',encoding='utf-8')))
count=len(rows);assert count==1
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/377_metadata.inc','sql/data/377_metadata.sql','sql/data/377_metadata_preview.sql','sql/data/377_metadata_undo.sql','scripts/tests/377_metadata.sql','scripts/tests/377_metadata_reject.sql','scripts/tests/377_metadata_publisher_reject.sql','scripts/tests/377_non_metadata.sql','scripts/bash/restore_377_metadata_test.sh']
first=rows[0];first_id=first['book_id'];isbn=first['proposed_isbn'];isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
nullid=next(r['book_id'] for r in rows if not r['publisher'])
for name in files:
 s=Path(name).read_text()
 for old,new in [('377_metadata','378_metadata'),('377_non_metadata','378_non_metadata'),('undo377metadata','undo378metadata'),('377 metadata','378 metadata'),('editions-377','editions-378'),('test377metadata','test378metadata'),('8828ab4200d02ca3d7317f8f653944d4ad2ec4db48bb949ca5e4b184a80c89e9',sha),('2320-376','2320-377'),('PGPORT=55883','PGPORT=55893'),('book_id=1822','book_id='+first_id)]:s=s.replace(old,new)
 s=re.sub(r' <> 2\b',' <> '+str(count),s).replace('2 ISBN additions',f'{count} ISBN additions').replace(' <> 1536',' <> '+str(1536-count))
 s=s.replace('[[ $(wc -l < "$out/applied.txt") == 2 ]]','[[ $(wc -l < "$out/applied.txt") == 1 ]]')
 s=re.sub(r'(WHERE publisher IS NULL\) <> )\d+',lambda m:m.group(1)+str(sum(not r['publisher'] for r in rows)),s)
 if name.endswith('.sh'):assert '[[ $status == 3 ]]' in s
 if name.endswith('_reject.sql'):
  s=s.replace('9782100511853',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('_publisher_reject.sql'):s=s.replace('book_id='+first_id,'book_id='+nullid)
 q=Path(name.replace('377','378'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
print(count,sha)
