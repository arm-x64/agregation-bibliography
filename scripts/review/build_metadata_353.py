#!/usr/bin/env python3
"""Regenerate checkpoint 353 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_352.py").read_text()
src=src.replace("isbn_decisions_352","isbn_decisions_353").replace("AJOUT_352","AJOUT_353").replace("locally derived checkpoint 351","locally derived checkpoint 352").replace("f84770e1cca50b832357ce0e786e220df50480a7da2b821400780cceeea486ad","8d6ad80b814f7ccda4d77c4e6a7aa562827cbe3e97ccca2a213bea050466a634").replace("data['version']==351","data['version']==352").replace("==1624","==1622")
Path("scripts/review/metadata_353.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-353.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/352_metadata.inc","sql/data/352_metadata.sql","sql/data/352_metadata_preview.sql","sql/data/352_metadata_undo.sql",
"scripts/tests/352_metadata.sql","scripts/tests/352_metadata_reject.sql","scripts/tests/352_non_metadata.sql","scripts/bash/restore_352_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("352_metadata","353_metadata").replace("352_non_metadata","353_non_metadata").replace("expected_metadata_352","expected_metadata_353").replace("undo352metadata","undo353metadata").replace("352 metadata","353 metadata").replace("editions-352","editions-353").replace("test352metadata","test353metadata")
    s=s.replace("6d194be7f5f5d39d7e97670bb532c93e506bed298920b239d34e8b32180eb883",sha)
    s=re.sub(r" <> 2\b"," <> "+str(count),s).replace("== 2 ]]","== "+str(count)+" ]]").replace("2 ISBN additions",f"{count} ISBN additions").replace(" <> 1622"," <> "+str(1622-count))
    s=s.replace("2320-351","2320-352").replace("PGPORT=55653","PGPORT=55663")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=2397","book_id="+first_id).replace("9782311002744",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("352","353"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
