#!/usr/bin/env python3
"""Regenerate checkpoint 354 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys, re
from pathlib import Path
src=Path("scripts/review/metadata_353.py").read_text()
src=src.replace("isbn_decisions_353","isbn_decisions_354").replace("AJOUT_353","AJOUT_354").replace("locally derived checkpoint 352","locally derived checkpoint 353").replace("8d6ad80b814f7ccda4d77c4e6a7aa562827cbe3e97ccca2a213bea050466a634","4448669a1bb26965149e912213901467875f84b90470b34de4f4c05427e5504b").replace("data['version']==352","data['version']==353").replace("==1622","==1617")
Path("scripts/review/metadata_354.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-354.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/353_metadata.inc","sql/data/353_metadata.sql","sql/data/353_metadata_preview.sql","sql/data/353_metadata_undo.sql",
"scripts/tests/353_metadata.sql","scripts/tests/353_metadata_reject.sql","scripts/tests/353_non_metadata.sql","scripts/bash/restore_353_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("353_metadata","354_metadata").replace("353_non_metadata","354_non_metadata").replace("expected_metadata_353","expected_metadata_354").replace("undo353metadata","undo354metadata").replace("353 metadata","354 metadata").replace("editions-353","editions-354").replace("test353metadata","test354metadata")
    s=s.replace("1245ba92e902bf63480ec33de87eae833ec48598b978974538da60a75cf82423",sha)
    s=re.sub(r" <> 5\b"," <> "+str(count),s).replace("== 5 ]]","== "+str(count)+" ]]").replace("5 ISBN additions",f"{count} ISBN additions").replace(" <> 1617"," <> "+str(1617-count))
    s=s.replace("2320-352","2320-353").replace("PGPORT=55663","PGPORT=55673")
    if name.endswith("_reject.sql"):
        s=s.replace("book_id=268","book_id="+first_id).replace("9782916352336",isbn)
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("353","354"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
