#!/usr/bin/env python3
"""Verify target and global normalized stem, including older malformed stored ISBNs."""
import csv,json,hashlib,collections,re,sys
from pathlib import Path
raw=Path('../catalogue374-root.json').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='39b989c949bec1288951d1cfa0b39a88b2cf1af7ea8045c87cea6452d6ad0dfb'
books={b['book_id']:b for b in json.loads(raw)['books']}
def stem(s):
 s=re.sub('[^0-9X]','',str(s).upper())
 return '978'+s[:9] if len(s)==10 else s[:12] if len(s)==13 else None
occupied=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occupied[stem(b['isbn'])].append(i)
rows=list(csv.DictReader(Path('logs/metadata/375_candidate_occurrences.tsv').open(),delimiter='\t'))
print('All historical candidate occurrences by normalized stem:',len(rows),'occupied',sum(bool(occupied[stem(r['candidate'])]) for r in rows))
for i,n in [(189,'9782711720699'),(207,'9782100065318'),(212,'9782711748082'),(272,'9782748354102'),(2279,'9782729849672'),(2934,'9782100513789')]:
 b=books[i];assert not b['isbn'] and not occupied[stem(n)]
 # Look beyond exact titles: all notices containing first author surname.
 author=b['authors'].split(';')[0].split()[-1].casefold()
 related=[(j,x['title'],x['authors'],x['isbn']) for j,x in books.items() if j!=i and x['authors'] and author in x['authors'].casefold()]
 print(i,n,'title',b['title'],'publisher',b['publisher'],'collision',occupied[stem(n)],'other notices',related)
