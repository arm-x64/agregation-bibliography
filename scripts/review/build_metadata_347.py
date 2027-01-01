#!/usr/bin/env python3
"""Regenerate checkpoint 347 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_346.py").read_text()
src=src.replace("isbn_decisions_346","isbn_decisions_347").replace("AJOUT_346","AJOUT_347").replace("published checkpoint 345","published checkpoint 346").replace("59dbdc23873674f8e9f97cb3328161fa4470d52f10e87cc514c589d9972bd568","441d540ca8cff716518ccd77f231309eb7badd7dde0a98d670f4678e62de46a3").replace("data['version']==345","data['version']==346").replace("==1657","==1651")
Path("scripts/review/metadata_347.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-347.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/346_metadata.inc","sql/data/346_metadata.sql","sql/data/346_metadata_preview.sql","sql/data/346_metadata_undo.sql",
"scripts/tests/346_metadata.sql","scripts/tests/346_metadata_reject.sql","scripts/tests/346_non_metadata.sql","scripts/bash/restore_346_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("346_metadata","347_metadata").replace("346_non_metadata","347_non_metadata").replace("expected_metadata_346","expected_metadata_347").replace("undo346metadata","undo347metadata").replace("346 metadata","347 metadata").replace("editions-346","editions-347").replace("test346metadata","test347metadata")
    s=s.replace("b08cac83135e04b0d96c92f36e10ceefbdbe4141bd8f73ff241d66407a8d42a8",sha)
    s=re.sub(r" <> 6\b"," <> "+str(count),s).replace("== 6","== "+str(count)).replace("6 ISBN additions",f"{count} ISBN additions").replace(" <> 1651"," <> "+str(1651-count))
    s=s.replace("2320-345","2320-346").replace("PGPORT=55593","PGPORT=55603")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=2566","book_id="+first_id).replace("9782130474982",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("346","347"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
