from pathlib import Path
src=Path('scripts/review/build_metadata_393.py').read_text()
s=src.replace('393','394').replace('392','393').replace('a840591faa62190f3e1e040441a8e5b891c5419a583d9d1482d036ed556cdf91','bc99dad9cbc9d2b3029ebde81bb13f3703f662149f773bc48360504fa90bec2e').replace('8a95110a996aac3f35491acde9e26c62b67f9c36b2f96a6c49685371c9d38c72','1fb1bdbe2fc4324663ef8375aaea0f8b97afb36e8366ab9e720189013db88adf').replace('[795,1132,441]','[795,1157,443]')
Path('scripts/review/build_metadata_394.py').write_text(s)
s=Path('scripts/review/build_393_sql_tests.py').read_text().replace('393','394').replace('55970','55971').replace('2320-392','2320-393').replace('1188-years','1163-years').replace('1879-eds','1877-eds').replace("fixture=next(str(r['book_id']) for r in rows if r['isbn'])","fixture=str(rows[0]['book_id'])").replace('Mutated original assigned ISBN','Mutated original ISBN (including NULL)')
Path('scripts/review/build_394_sql_tests.py').write_text(s)
