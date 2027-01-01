#!/usr/bin/env python3
"""Regenerate checkpoint 348 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_347.py").read_text()
src=src.replace("isbn_decisions_347","isbn_decisions_348").replace("AJOUT_347","AJOUT_348").replace("published checkpoint 346","published checkpoint 347").replace("441d540ca8cff716518ccd77f231309eb7badd7dde0a98d670f4678e62de46a3","21a8381603d450f3cbb5ab03765ea41ea427c6a820e57810de5a7b6aaf0d0d43").replace("data['version']==346","data['version']==347").replace("==1651","==1646")
Path("scripts/review/metadata_348.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-348.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/347_metadata.inc","sql/data/347_metadata.sql","sql/data/347_metadata_preview.sql","sql/data/347_metadata_undo.sql",
"scripts/tests/347_metadata.sql","scripts/tests/347_metadata_reject.sql","scripts/tests/347_non_metadata.sql","scripts/bash/restore_347_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("347_metadata","348_metadata").replace("347_non_metadata","348_non_metadata").replace("expected_metadata_347","expected_metadata_348").replace("undo347metadata","undo348metadata").replace("347 metadata","348 metadata").replace("editions-347","editions-348").replace("test347metadata","test348metadata")
    s=s.replace("83ae2e13166a1cb6fa62a2b3a542d639308850c6a6d280486080d3a4373b7084",sha)
    s=re.sub(r" <> 5\b"," <> "+str(count),s).replace("== 5","== "+str(count)).replace("5 ISBN additions",f"{count} ISBN additions").replace(" <> 1646"," <> "+str(1646-count))
    s=s.replace("2320-346","2320-347").replace("PGPORT=55603","PGPORT=55613")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=2679","book_id="+first_id).replace("9782916352008",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("347","348"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
