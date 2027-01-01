"""Read-only scan of original bibliography rows for unresolved metadata witnesses.

Output is a candidate register, not permission to change metadata. An ISBN
in a URL or citation may identify a different binding, edition or compound work.
"""
import csv
import hashlib
import json
from pathlib import Path
import re
import sys

data_bytes = Path(sys.argv[1]).read_bytes()
assert hashlib.sha256(data_bytes).hexdigest() == '3312aa4ec4f9d753ee11d2312d48a484b40ed43b7f09c3236ef8a419f4c28797'
data = json.loads(data_bytes)
books = {b['book_id']: b for b in data['books']}
cache = {}


def canonical(value):
    value = re.sub(r'[^0-9Xx]', '', str(value)).upper()
    if len(value) == 10 and value[:9].isdigit() and (value[-1].isdigit() or value[-1] == 'X'):
        if sum((10-i)*(10 if x == 'X' else int(x)) for i, x in enumerate(value)) % 11:
            return None
        value = '978' + value[:9]
        return value + str(-sum((1 if i % 2 == 0 else 3)*int(x) for i,x in enumerate(value)) % 10)
    if len(value) == 13 and value.isdigit() and value.startswith(('978', '979')):
        if sum((1 if i % 2 == 0 else 3)*int(x) for i,x in enumerate(value)) % 10 == 0:
            return value
    return None


known = {}
for book_id, book in books.items():
    isbn = canonical(book['isbn'])
    if isbn:
        known.setdefault(isbn, []).append(book_id)

isbn_pat = re.compile(r'(?<!\d)(97[89]\d{10}|\d{9}[0-9Xx])(?!\d)')
for s in data['sources']:
    b = books[s['book_id']]
    if b['isbn'] is not None and b['publication_year'] is not None and b['edition_label'] is not None:
        continue
    f = s['source_filename']
    repaired = Path('data/csv_repaired') / f
    path = repaired if repaired.is_file() else Path('data/csv') / f
    if not path.is_file():
        continue
    if f not in cache:
        with path.open(encoding='utf-8-sig', newline='') as inp:
            line = inp.readline()
            inp.seek(0)
            cache[f] = list(csv.DictReader(inp, delimiter=';' if line.count(';') > line.count(',') else ','))
    if not 1 <= s['row'] <= len(cache[f]):
        continue
    row = cache[f][s['row']-1]
    if None in row:
        # A surplus field means the CSV is ambiguous; never infer alignment.
        continue
    raw_isbn = (row.get('ISBN') or '').strip()
    isbn = canonical(raw_isbn)
    urls = ' '.join((row.get(k) or '') for k in ('source_url', 'source', 'URL / Référence'))
    candidates = sorted({v for m in isbn_pat.findall(urls) if (v := canonical(m))})
    year = (row.get('year') or row.get('Année') or '').strip()
    edition = (row.get('edition') or row.get('Édition') or '').strip()
    if ((b['isbn'] is None and (raw_isbn or candidates)) or
        (b['publication_year'] is None and re.fullmatch(r'\d{4}', year)) or
        (b['edition_label'] is None and edition)):
        print(json.dumps({'book_id': b['book_id'], 'title': b['title'], 'authors': b['authors'],
                          'current_isbn': b['isbn'], 'current_year': b['publication_year'],
                          'current_edition': b['edition_label'], 'source_file': f, 'row': s['row'],
                          'raw_isbn': raw_isbn, 'isbn13': isbn, 'existing_ids': known.get(isbn, []),
                          'url_isbns': candidates, 'url_collisions': {x:known.get(x, []) for x in candidates},
                          'raw_year': year, 'raw_edition': edition, 'source_url': urls}, ensure_ascii=False))
