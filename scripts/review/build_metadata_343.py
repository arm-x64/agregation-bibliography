#!/usr/bin/env python3
"""Regenerate checkpoint 343 guarded SQL/tests from proven 342 pattern and verified CSV."""
import csv, hashlib, sys
from pathlib import Path
src=Path("scripts/review/metadata_342.py").read_text()
a=src.index("DECISIONS = {"); b=src.index("\ndef body",a)
src=src[:a]+'''from isbn_decisions_343 import REVIEWED
DECISIONS = {i:(isbn,None,None,reason+" ; "+evidence)
             for i,(status,isbn,reason,evidence) in REVIEWED.items()
             if status=="AJOUT_343"}
'''+src[b:]
src=src.replace("published checkpoint 341","published checkpoint 342").replace("53741ce73b56b42cfcddc2bf9b899f44a7557fc58a86072a237ea266a8c666cd","ead091fabbe68a7f38dcb36228ae72607e69c52660fc26a36baf9acd0095ffb8").replace("data['version']==341","data['version']==342").replace("==1717","==1693")
Path("scripts/review/metadata_343.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-343.csv",encoding="utf-8")))
count=len(rows); assert count>0
canonical='\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()
sha=hashlib.sha256(canonical).hexdigest()
files=["sql/data/342_metadata.inc","sql/data/342_metadata.sql","sql/data/342_metadata_preview.sql","sql/data/342_metadata_undo.sql",
"scripts/tests/342_metadata.sql","scripts/tests/342_metadata_reject.sql","scripts/tests/342_non_metadata.sql","scripts/bash/restore_342_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    p=Path(name); s=p.read_text()
    s=s.replace("342_metadata","343_metadata").replace("342_non_metadata","343_non_metadata").replace("expected_metadata_342","expected_metadata_343").replace("undo342metadata","undo343metadata").replace("342 metadata","343 metadata").replace("editions-342","editions-343").replace("test342metadata","test343metadata")
    s=s.replace("29ac2ed1c12785820225ee974e9898b186c15c563cf0577bff447d07f38e2f52",sha)
    s=s.replace(" <> 24"," <> "+str(count)).replace("== 24","== "+str(count)).replace("24 ISBN additions",f"{count} ISBN additions").replace(" <> 1693"," <> "+str(1693-count))
    s=s.replace("2320-341","2320-342").replace("PGPORT=55553","PGPORT=55563")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=848","book_id="+first_id).replace("9783540407140",isbn).replace("'3-540-40714-6'","'"+isbn10+"'")
        old_year=first["publication_year"]
        new_year=int(old_year)+1 if old_year else 2005
        s=s.replace("publication_year=2005","publication_year="+str(new_year))
    q=Path(name.replace("342","343")); q.write_text(s)
    if name.endswith(".sh"): q.chmod(0o755)
print(count,sha)
