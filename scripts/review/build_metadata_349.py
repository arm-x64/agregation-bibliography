#!/usr/bin/env python3
"""Regenerate checkpoint 349 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_348.py").read_text()
src=src.replace("isbn_decisions_348","isbn_decisions_349").replace("AJOUT_348","AJOUT_349").replace("published checkpoint 347","locally derived checkpoint 348").replace("21a8381603d450f3cbb5ab03765ea41ea427c6a820e57810de5a7b6aaf0d0d43","003fb83120ca5a1b6f263a1c5c177595ef41ac05d96595bb7bf6a2911889811b").replace("data['version']==347","data['version']==348").replace("==1646","==1641")
Path("scripts/review/metadata_349.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-349.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/348_metadata.inc","sql/data/348_metadata.sql","sql/data/348_metadata_preview.sql","sql/data/348_metadata_undo.sql",
"scripts/tests/348_metadata.sql","scripts/tests/348_metadata_reject.sql","scripts/tests/348_non_metadata.sql","scripts/bash/restore_348_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("348_metadata","349_metadata").replace("348_non_metadata","349_non_metadata").replace("expected_metadata_348","expected_metadata_349").replace("undo348metadata","undo349metadata").replace("348 metadata","349 metadata").replace("editions-348","editions-349").replace("test348metadata","test349metadata")
    s=s.replace("9e4292beb01764084a3ecfad2e07f54632ad3f17c6d753495d7ddad60144d4d9",sha)
    s=re.sub(r" <> 5\b"," <> "+str(count),s).replace("== 5","== "+str(count)).replace("5 ISBN additions",f"{count} ISBN additions").replace(" <> 1641"," <> "+str(1641-count))
    s=s.replace("2320-347","2320-348").replace("PGPORT=55613","PGPORT=55623")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=2753","book_id="+first_id).replace("9780486633312",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("348","349"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
