#!/usr/bin/env python3
"""Regenerate checkpoint 351 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_350.py").read_text()
src=src.replace("isbn_decisions_350","isbn_decisions_351").replace("AJOUT_350","AJOUT_351").replace("locally derived checkpoint 349","locally derived checkpoint 350").replace("e6c461767e77ad6000659aff15b8fe587b9ccf231c52414f3a81396844a44e36","43def453551980a1f6b96bdf361e90812c33ab820fd9139860affd2dc2994ef9").replace("data['version']==349","data['version']==350").replace("==1634","==1628")
Path("scripts/review/metadata_351.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-351.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/350_metadata.inc","sql/data/350_metadata.sql","sql/data/350_metadata_preview.sql","sql/data/350_metadata_undo.sql",
"scripts/tests/350_metadata.sql","scripts/tests/350_metadata_reject.sql","scripts/tests/350_non_metadata.sql","scripts/bash/restore_350_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("350_metadata","351_metadata").replace("350_non_metadata","351_non_metadata").replace("expected_metadata_350","expected_metadata_351").replace("undo350metadata","undo351metadata").replace("350 metadata","351 metadata").replace("editions-350","editions-351").replace("test350metadata","test351metadata")
    s=s.replace("bcf0fc0643d4f1623afba7d3b38f44f643e56c9fab78f58ba43768adb5469322",sha)
    s=re.sub(r" <> 6\b"," <> "+str(count),s).replace("== 6","== "+str(count)).replace("6 ISBN additions",f"{count} ISBN additions").replace(" <> 1628"," <> "+str(1628-count))
    s=s.replace("2320-349","2320-350").replace("PGPORT=55633","PGPORT=55643")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=594","book_id="+first_id).replace("9780471434191",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("350","351"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
