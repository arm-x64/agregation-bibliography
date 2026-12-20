"""Cross-check each candidate against PDF locations and original HTML where available.

Inputs: inventory, citation_files.sql output and locate_duplicate_citations.py output.
The JSON lines report provides review leads only. No database changes.
"""
import html
import json
import re
import sys
from pathlib import Path

inventory, citations, locations = map(Path, sys.argv[1:])
pairs = [tuple(map(int, line.split('|')[:2])) for line in inventory.read_text().splitlines()
         if re.match(r'^ *\d+ *[|]', line)]
books = {key: {} for pair in pairs for key in pair}
for line in citations.read_text().splitlines():
    if line.startswith('['):
        key, filename, row, uid, raw = json.loads(line)
        if key in books:
            books[key][uid] = (filename, row, raw)

# Exact archived text, including the date only when printed in the source.
fallbacks = {
    'f0c2ec07-8146-442f-9a1e-1a5dba70ffc8': 'F. Filbet, Analyse numérique, Dunod, 2013',
    '7c7d7ea6-e8bc-4bd5-8c16-bd70df57c606': 'Samuel : Théorie algébrique des nombres',
}
found = {key: {} for key in books}
for line in locations.read_text().splitlines():
    key, uid, pdf, row, score, page, passage = json.loads(line)
    filename, expected, raw = books[key][uid]
    if expected != row or uid in found[key]:
        raise ValueError((key, uid, row))
    entry = dict(uid=uid, file=pdf, page=page, passage=passage,
                 year=raw.get('year'), edition=raw.get('edition'), isbn=raw.get('ISBN'))
    if not page and uid in fallbacks:
        path = Path('data/original/html') / Path(filename).with_suffix('.html').name
        source = ' '.join(html.unescape(path.read_text()).split())
        if fallbacks[uid] in source:
            entry.update(file=path.name, passage=fallbacks[uid])
    found[key][uid] = entry

for key, sources in books.items():
    if not sources or sources.keys() != found[key].keys():
        raise ValueError(f'Incomplete citation set for {key}')
for a, b in pairs:
    print(json.dumps({key: list(found[key].values()) for key in (a, b)}, ensure_ascii=False))
