#!/usr/bin/env python3
import csv,json,re,hashlib,collections
from pathlib import Path
repo=Path('../bib-372-metadata');p=Path('../catalogue372-reviewed.json');raw=p.read_bytes();assert hashlib.sha256(raw).hexdigest()=='101e2a3d5fc4b43c393fc2d479f23fddcf5d61dac19f475230c79811ba368d26';data=json.loads(raw);books={x['book_id']:x for x in data['books']};assert sum(not b['isbn'] for b in books.values())==1562
q=list(csv.DictReader((repo/'data/review/isbn-queue-372.csv').open())); dated=[r for r in q if r['status']=='HOLD_CONCRET' and r['publication_year']]; print('Dated HOLD total',len(dated));
def stem(isbn):
 c=re.sub(r'[^0-9X]','',isbn.upper());return '978'+c[:9] if len(c)==10 else c[:12] if len(c)==13 else None
occupied=collections.defaultdict(list)
for i,r in books.items():
 if r['isbn']:occupied[stem(str(r['isbn']))].append(i)
for i,isbn in [(1090,'9782340097995'),(1619,'9782356710291'),(1816,'9782916352657'),(2210,'9782340014817')]:
 assert not books[i]['isbn'] and not occupied[stem(isbn)];print('No local equivalent',i,isbn)
for r in dated:
 print(r['book_id'],r['title'],r['publication_year'],r['reason'],sep='\t')
