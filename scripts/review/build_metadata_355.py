#!/usr/bin/env python3
"""Regenerate checkpoint 355 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_354.py").read_text()
src=src.replace("isbn_decisions_354","isbn_decisions_355").replace("AJOUT_354","AJOUT_355").replace("locally derived checkpoint 353","locally derived checkpoint 354").replace("4448669a1bb26965149e912213901467875f84b90470b34de4f4c05427e5504b","785f3f1faa2a47b3709638f0e420bdfc40fe235360220dfcd188b3f116143bb6").replace("data['version']==353","data['version']==354").replace("==1617","==1609")
Path("scripts/review/metadata_355.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-355.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/354_metadata.inc","sql/data/354_metadata.sql","sql/data/354_metadata_preview.sql","sql/data/354_metadata_undo.sql",
"scripts/tests/354_metadata.sql","scripts/tests/354_metadata_reject.sql","scripts/tests/354_non_metadata.sql","scripts/bash/restore_354_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("354_metadata","355_metadata").replace("354_non_metadata","355_non_metadata").replace("expected_metadata_354","expected_metadata_355").replace("undo354metadata","undo355metadata").replace("354 metadata","355 metadata").replace("editions-354","editions-355").replace("test354metadata","test355metadata")
    s=s.replace("9893a8a4e093d470ac4643b2bd9114e37ba0522891ab009e58674bc48bd23128",sha)
    s=re.sub(r" <> 8\b"," <> "+str(count),s).replace("== 8 ]]","== "+str(count)+" ]]").replace("8 ISBN additions",f"{count} ISBN additions").replace(" <> 1609"," <> "+str(1609-count))
    s=s.replace("2320-353","2320-354").replace("PGPORT=55673","PGPORT=55683")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=444","book_id="+first_id).replace("9782340013049",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("354","355"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
