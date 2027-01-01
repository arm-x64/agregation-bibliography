#!/usr/bin/env python3
import csv, json
from pathlib import Path
q=list(csv.DictReader(open('data/review/isbn-queue-352.csv',encoding='utf-8')))
rows=[r for r in q if r['priority']=='5_IDENTITE' and r['status']=='A_REVOIR'][:35]
raw=list(csv.DictReader(open('data/csv/agreg-maths.fr__livres.csv',encoding='utf-8')))
books=json.load(open('../catalogue352-reviewed.json'))['books']
for r in rows:
 i=int(r['book_id']); print(i,r['title'],r['authors'],r['publisher'],r['duplicate_candidates'],r['original_citations']); print('RAW',raw[i-1] if i>=2 else None)
 for b in books:
  if b['book_id'] in [int(v) for v in r['duplicate_candidates'].split(';') if v]: print('ALT',b['book_id'],b['title'],b['isbn'],b['publication_year'],b['edition_label'])
import re
html=Path("data/original/html/agreg-maths.fr__livres.html").read_text(encoding="utf-8")
for i in [48,79,94,103,133,155,161,172,192,206,207,212,216,218,229,230,231,235,238,260,264,268,297,316,322,327,333,343,345,349,350,352,357,358,360]:
 item=raw[i-1]; matches=[(u,t,a) for u,t,a in re.findall(r'<td><a href="([^"]+)">(.*?)</a></td>\s*<td>(.*?)</td>',html) if t==item["\ufefftitle"]]
 print("SOURCE",i,matches)
for name in ['DÍAZ-TOCA','TRUFFAULT','DEBEAUMARCHÉ','BOYER','CALAIS','GARNIER','Daniel LI','REY','LEGRAND','DEMAZURE']:
 print('AUTHOR',name)
 for b in books:
  if name.casefold() in (b.get('authors') or '').casefold(): print(b['book_id'],b['title'],b['isbn'],b['publisher'],b['publication_year'])
