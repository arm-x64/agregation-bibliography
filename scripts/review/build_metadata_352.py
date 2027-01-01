#!/usr/bin/env python3
"""Regenerate checkpoint 352 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_351.py").read_text()
src=src.replace("isbn_decisions_351","isbn_decisions_352").replace("AJOUT_351","AJOUT_352").replace("locally derived checkpoint 350","locally derived checkpoint 351").replace("43def453551980a1f6b96bdf361e90812c33ab820fd9139860affd2dc2994ef9","f84770e1cca50b832357ce0e786e220df50480a7da2b821400780cceeea486ad").replace("data['version']==350","data['version']==351").replace("==1628","==1624")
Path("scripts/review/metadata_352.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-352.csv",encoding="utf-8")))
count=len(rows); assert count==2
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/351_metadata.inc","sql/data/351_metadata.sql","sql/data/351_metadata_preview.sql","sql/data/351_metadata_undo.sql",
"scripts/tests/351_metadata.sql","scripts/tests/351_metadata_reject.sql","scripts/tests/351_non_metadata.sql","scripts/bash/restore_351_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("351_metadata","352_metadata").replace("351_non_metadata","352_non_metadata").replace("expected_metadata_351","expected_metadata_352").replace("undo351metadata","undo352metadata").replace("351 metadata","352 metadata").replace("editions-351","editions-352").replace("test351metadata","test352metadata")
    s=s.replace("0c527b892fba061727c125f6d34590636085209816e99a5c808cd78fbb122a15",sha)
    s=re.sub(r" <> 4\b"," <> "+str(count),s).replace("== 4","== "+str(count)).replace("4 ISBN additions",f"{count} ISBN additions").replace(" <> 1624"," <> "+str(1624-count))
    s=s.replace("2320-350","2320-351").replace("PGPORT=55643","PGPORT=55653")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=906","book_id="+first_id).replace("9780471117094",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("351","352"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
