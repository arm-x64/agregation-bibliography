import csv,json
from pathlib import Path
d=json.loads(Path('../catalogue421-root.json').read_text())
src=[r for r in d['sources'] if r['book_id'] in [3016,3027,2165,3047,3061]]
for r in src:
 p=Path('data/csv_repaired')/r['source_filename']
 if not p.exists():p=Path('data/csv')/r['source_filename']
 print(r['book_id'],p.name,r['row'],list(csv.DictReader(p.open()))[r['row']-1])
