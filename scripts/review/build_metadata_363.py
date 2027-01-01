#!/usr/bin/env python3
"""Construct guarded checkpoint363 from validated checkpoint362, allowing one exact NULL publisher."""
import csv,hashlib,sys,re
from pathlib import Path
src=Path('scripts/review/metadata_362.py').read_text()
src=src.replace('isbn_decisions_362','isbn_decisions_363').replace('AJOUT_362','AJOUT_363').replace('verified checkpoint 360','locally derived checkpoint 362').replace('58733d072dad2bb2cec734bc5afdb78b3b50e7cb9b86f86a6d41d40da811c2ae','338267461abf33476ff5b2e2149248d5519d3f022c99e605e92c8dda99dade99').replace("data['version']==360","data['version']==362").replace('==1593','==1588').replace("assert b['subject'] and b['authors'] and b['publisher']","assert b['subject'] and b['authors']\n        assert (b['publisher'] is None) == (i == 400)")
Path('scripts/review/metadata_363.py').write_text(src)
if len(sys.argv)==1:sys.exit(0)
rows=list(csv.DictReader(open('data/review/editions-363.csv',encoding='utf-8')))
count=len(rows);assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=['sql/data/362_metadata.inc','sql/data/362_metadata.sql','sql/data/362_metadata_preview.sql','sql/data/362_metadata_undo.sql','scripts/tests/362_metadata.sql','scripts/tests/362_metadata_reject.sql','scripts/tests/362_non_metadata.sql','scripts/bash/restore_362_metadata_test.sh']
first=rows[0]; first_id=first['book_id'];isbn=first['proposed_isbn']; isbn10body=isbn[3:12];check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+('X' if check==10 else str(check))
for name in files:
 s=Path(name).read_text()
 for old,new in [('362_metadata','363_metadata'),('362_non_metadata','363_non_metadata'),('expected_metadata_362','expected_metadata_363'),('undo362metadata','undo363metadata'),('362 metadata','363 metadata'),('editions-362','editions-363'),('test362metadata','test363metadata'),('4cd6f98b4d0d2c1f5c87c521913d64f7170b107acda18abee7c6794975ebe299',sha),('2320-360','2320-362'),('PGPORT=55753','PGPORT=55763')]:s=s.replace(old,new)
 s=re.sub(r' <> 5\b',' <> '+str(count),s).replace('== 5 ]]','== '+str(count)+' ]]').replace('5 ISBN additions',f'{count} ISBN additions').replace(' <> 1588',' <> '+str(1588-count))
 if name.endswith('.inc'):
  s=s.replace('publisher text NOT NULL','publisher text').replace('authors,publisher,coalesce(publication_year','authors,coalesce(publisher,\'\'),coalesce(publication_year')
  # EXCEPT is NULL-safe; only the one reviewed row may have NULL publisher.
  s=s.replace(' OR EXISTS (SELECT 1 FROM pg_temp.metadata_342 WHERE\n       (isbn'," OR EXISTS (SELECT 1 FROM pg_temp.metadata_342 WHERE (publisher IS NULL) IS DISTINCT FROM (book_id=400))\n OR EXISTS (SELECT 1 FROM pg_temp.metadata_342 WHERE\n       (isbn")
 if name.endswith('_reject.sql'):
  s=s.replace('book_id=252','book_id='+first_id).replace('9782729806668',isbn)
  s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
 if name.endswith('scripts/tests/362_metadata.sql'):
  s=s.replace(' OR (SELECT count(*) FROM public.book_source) <> 3221',' OR EXISTS (SELECT book_id,publisher FROM expected_metadata_363 EXCEPT SELECT book_id,publisher FROM public.book)\n OR (SELECT count(*) FROM public.book_source) <> 3221')
 if name.endswith('.sh'):
  s=s.replace("reject collision ","reject publisher '363 metadata: identity or provenance mismatch' \"$before\" -f scripts/tests/363_metadata_publisher_reject.sql\nreject collision ",1).replace('5 expected refusals','6 expected refusals')
 q=Path(name.replace('362','363'));q.write_text(s)
 if name.endswith('.sh'):q.chmod(0o755)
Path('scripts/tests/363_metadata_publisher_reject.sql').write_text("\\set ON_ERROR_STOP on\nBEGIN;\nUPDATE public.book_record SET publisher='Cassini' WHERE book_id=400;\n\\set undo363metadata false\n\\ir ../../sql/data/363_metadata.inc\nROLLBACK;\n")
print(count,sha)
