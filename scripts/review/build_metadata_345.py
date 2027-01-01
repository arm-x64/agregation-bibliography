#!/usr/bin/env python3
"""Regenerate checkpoint 345 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_344.py").read_text()
src=src.replace("isbn_decisions_344","isbn_decisions_345").replace("AJOUT_344","AJOUT_345").replace("published checkpoint 343","published checkpoint 344").replace("530bb90f30b270bda9caf83eeabc0dfc8b1c96088a037200646aa6ec7c324dcd","560ccea39d76ff8f785a9c750c80d317415b13623190796e39cc2af9d0726f40").replace("data['version']==343","data['version']==344").replace("==1685","==1669")
Path("scripts/review/metadata_345.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-345.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/344_metadata.inc","sql/data/344_metadata.sql","sql/data/344_metadata_preview.sql","sql/data/344_metadata_undo.sql",
"scripts/tests/344_metadata.sql","scripts/tests/344_metadata_reject.sql","scripts/tests/344_non_metadata.sql","scripts/bash/restore_344_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("344_metadata","345_metadata").replace("344_non_metadata","345_non_metadata").replace("expected_metadata_344","expected_metadata_345").replace("undo344metadata","undo345metadata").replace("344 metadata","345 metadata").replace("editions-344","editions-345").replace("test344metadata","test345metadata")
    s=s.replace("a0af28ef9a53a711b4ccb006fa324b2576c628cfbba489c638207da07126c5bc",sha)
    s=re.sub(r" <> 16\b"," <> "+str(count),s).replace("== 16","== "+str(count)).replace("16 ISBN additions",f"{count} ISBN additions").replace(" <> 1669"," <> "+str(1669-count))
    s=s.replace("2320-343","2320-344").replace("PGPORT=55573","PGPORT=55583")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=1151","book_id="+first_id).replace("9782729886387",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("344","345"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
