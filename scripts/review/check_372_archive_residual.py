#!/usr/bin/env python3
import csv,json,re,hashlib,collections
from pathlib import Path
repo=Path('../bib-371-metadata'); projection=Path('../catalogue371-reviewed.json'); raw=projection.read_bytes();assert hashlib.sha256(raw).hexdigest()=='9ab528e1aaa66cc19c5425dc42c91fcb70e4e824e12c0d29558742f7d97fcc79'
d=json.loads(raw);assert d['version']==371; b={x['book_id']:x for x in d['books']};assert sum(not x['isbn'] for x in b.values())==1567
def stem(isbn):
 c=re.sub(r'[^0-9X]','',isbn.upper());return '978'+c[:9] if len(c)==10 else c[:12] if len(c)==13 else None
occupied=collections.defaultdict(list)
for i,r in b.items():
 if r['isbn']:occupied[stem(str(r['isbn']))].append(i)
print('1708 candidate existing:',occupied[stem('9782340102743')]);assert not occupied[stem('9782340102743')]
print('971 possible candidate existing:',occupied[stem('9782100744763')])
rows=list(csv.DictReader((repo/'data/review/371_archive_hits.csv').open()));groups=collections.defaultdict(list)
for r in rows:
 if not occupied[stem(r['isbn13'])]:groups[r['isbn13']].append(r)
print('Still unoccupied archive identifiers:',len(groups))
for isbn,rs in sorted(groups.items()):
 ids=sorted({int(i) for r in rs for i in r['candidate_ids'].split(';') if i and not b[int(i)]['isbn']});print('\n',isbn,'occurrences',len(rs),'nearby HOLD',ids)
 print(' ',rs[0]['file'],rs[0]['position'],rs[0]['context'])
 print(' related:',[(i,b[i]['title']) for i in ids])
