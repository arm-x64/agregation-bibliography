#!/usr/bin/env python3
"""Regenerate checkpoint 344 guarded SQL/tests from previous validated checkpoint."""
import csv, hashlib, sys
from pathlib import Path
src=Path("scripts/review/metadata_343.py").read_text()
src=src.replace("isbn_decisions_343","isbn_decisions_344").replace("AJOUT_343","AJOUT_344").replace("published checkpoint 342","published checkpoint 343").replace("ead091fabbe68a7f38dcb36228ae72607e69c52660fc26a36baf9acd0095ffb8","530bb90f30b270bda9caf83eeabc0dfc8b1c96088a037200646aa6ec7c324dcd").replace("data['version']==342","data['version']==343").replace("==1693","==1685")
Path("scripts/review/metadata_344.py").write_text(src)
if len(sys.argv)==1: sys.exit(0)
rows=list(csv.DictReader(open("data/review/editions-344.csv",encoding="utf-8")))
count=len(rows); assert count>0
sha=hashlib.sha256('\n'.join('\t'.join(r[k] for k in rows[0]) for r in rows).encode()).hexdigest()
files=["sql/data/343_metadata.inc","sql/data/343_metadata.sql","sql/data/343_metadata_preview.sql","sql/data/343_metadata_undo.sql",
"scripts/tests/343_metadata.sql","scripts/tests/343_metadata_reject.sql","scripts/tests/343_non_metadata.sql","scripts/bash/restore_343_metadata_test.sh"]
first=rows[0]; first_id=first["book_id"]; isbn=first["proposed_isbn"]
isbn10body=isbn[3:12]; check=(-sum((10-i)*int(c) for i,c in enumerate(isbn10body)))%11
isbn10=isbn10body+("X" if check==10 else str(check))
for name in files:
    s=Path(name).read_text()
    s=s.replace("343_metadata","344_metadata").replace("343_non_metadata","344_non_metadata").replace("expected_metadata_343","expected_metadata_344").replace("undo343metadata","undo344metadata").replace("343 metadata","344 metadata").replace("editions-343","editions-344").replace("test343metadata","test344metadata")
    s=s.replace("60066bc2b4c6e7009825d0120b65693e6ff40abdc17d4fef68137b2ca744b508",sha)
    s=s.replace(" <> 8"," <> "+str(count)).replace("== 8","== "+str(count)).replace("8 ISBN additions",f"{count} ISBN additions").replace(" <> 1685"," <> "+str(1685-count))
    s=s.replace("2320-342","2320-343").replace("PGPORT=55563","PGPORT=55573")
    if name.endswith("_reject.sql"): s=s.replace("book_id=984","book_id="+first_id).replace("9781784062316",isbn).replace("'1784062316'","'"+isbn10+"'")
    # 343 first ISBN rejection equivalent may not use exact above check digit; derive from previous script literal.
    if name.endswith("_reject.sql"):
        import re
        s=re.sub(r"SET isbn='[^']+' WHERE book_id=3",f"SET isbn='{isbn10}' WHERE book_id=3",s)
    q=Path(name.replace("343","344"));q.write_text(s)
    if name.endswith(".sh"):q.chmod(0o755)
print(count,sha)
