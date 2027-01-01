#!/usr/bin/env python3
"""Regenerate checkpoint 350 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_349.py").read_text()
src=src.replace("isbn_decisions_349","isbn_decisions_350").replace("AJOUT_349","AJOUT_350").replace("locally derived checkpoint 348","locally derived checkpoint 349").replace("003fb83120ca5a1b6f263a1c5c177595ef41ac05d96595bb7bf6a2911889811b","e6c461767e77ad6000659aff15b8fe587b9ccf231c52414f3a81396844a44e36").replace("data['version']==348","data['version']==349").replace("==1641","==1634")
Path("scripts/review/metadata_350.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-350.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/349_metadata.inc","sql/data/349_metadata.sql","sql/data/349_metadata_preview.sql","sql/data/349_metadata_undo.sql",
"scripts/tests/349_metadata.sql","scripts/tests/349_metadata_reject.sql","scripts/tests/349_non_metadata.sql","scripts/bash/restore_349_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("349_metadata","350_metadata").replace("349_non_metadata","350_non_metadata").replace("expected_metadata_349","expected_metadata_350").replace("undo349metadata","undo350metadata").replace("349 metadata","350 metadata").replace("editions-349","editions-350").replace("test349metadata","test350metadata")
    s=s.replace("28fed6b4132f3ad9ab1e47aeefbaaed4df7ca5e19e98006795a2368ce00161f1",sha)
    s=re.sub(r" <> 7\b"," <> "+str(count),s).replace("== 7","== "+str(count)).replace("7 ISBN additions",f"{count} ISBN additions").replace(" <> 1634"," <> "+str(1634-count))
    s=s.replace("2320-348","2320-349").replace("PGPORT=55623","PGPORT=55633")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=740","book_id="+first_id).replace("9780201896848",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("349","350"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
