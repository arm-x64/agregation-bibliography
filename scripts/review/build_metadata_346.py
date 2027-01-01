#!/usr/bin/env python3
"""Regenerate checkpoint 346 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_345.py").read_text()
src=src.replace("isbn_decisions_345","isbn_decisions_346").replace("AJOUT_345","AJOUT_346").replace("published checkpoint 344","published checkpoint 345").replace("560ccea39d76ff8f785a9c750c80d317415b13623190796e39cc2af9d0726f40","59dbdc23873674f8e9f97cb3328161fa4470d52f10e87cc514c589d9972bd568").replace("data['version']==344","data['version']==345").replace("==1669","==1657")
Path("scripts/review/metadata_346.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-346.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/345_metadata.inc","sql/data/345_metadata.sql","sql/data/345_metadata_preview.sql","sql/data/345_metadata_undo.sql",
"scripts/tests/345_metadata.sql","scripts/tests/345_metadata_reject.sql","scripts/tests/345_non_metadata.sql","scripts/bash/restore_345_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("345_metadata","346_metadata").replace("345_non_metadata","346_non_metadata").replace("expected_metadata_345","expected_metadata_346").replace("undo345metadata","undo346metadata").replace("345 metadata","346 metadata").replace("editions-345","editions-346").replace("test345metadata","test346metadata")
    s=s.replace("f4259045baa285d30d9236114af86e49b37bf5b0392f440b7dcd5824cfefd7fb",sha)
    s=re.sub(r" <> 12\b"," <> "+str(count),s).replace("== 12","== "+str(count)).replace("12 ISBN additions",f"{count} ISBN additions").replace(" <> 1657"," <> "+str(1657-count))
    s=s.replace("2320-344","2320-345").replace("PGPORT=55583","PGPORT=55593")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=482","book_id="+first_id).replace("9782876470897",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("345","346"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
