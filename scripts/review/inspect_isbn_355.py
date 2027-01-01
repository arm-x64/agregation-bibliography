#!/usr/bin/env python3
import csv,json,re,html
from pathlib import Path
q=list(csv.DictReader(open('data/review/isbn-queue-354.csv',encoding='utf-8')))
rows=[r for r in q if r['priority']=='5_IDENTITE' and r['status']=='A_REVOIR'][:35]
books=json.load(open('../catalogue354-reviewed.json'))['books']
def terms(t):return set(re.findall(r'\w+',t.casefold()))
for r in rows:
 i=int(r['book_id']);print('\n',i,r['title'],r['authors'],r['publisher'],r['original_citations'])
 for loc in r['original_citations'].split('; '):
  filename,_,number=loc.rpartition(':');p=Path('data/csv')/filename
  if p.is_file():
   raw=list(csv.DictReader(p.open(encoding='utf-8-sig')));print('RAW',raw[int(number)-1])
   hp=Path('data/original/html')/(filename.removesuffix('.csv')+'.html')
   if hp.is_file():
    s=hp.read_text(errors='replace'); title=raw[int(number)-1].get('title',''); pat=re.escape(title)
    if title:
     for m in list(re.finditer(pat,s,re.I))[:3]:print('HTML',html.unescape(s[max(0,m.start()-220):m.end()+220]).replace('\n',' '))
 for b in books:
  if b['book_id']==i:continue
  names={a.split()[-1].casefold() for a in r['authors'].split('; ') if a.strip()}
  if names.intersection(terms(b.get('authors') or '')) and (len(terms(r['title'])&terms(b['title']))/max(1,min(len(terms(r['title'])),len(terms(b['title']))))>=0.65):print('RELATED',b['book_id'],b['title'],b['isbn'],b['publisher'],b['publication_year'],b['edition_label'])
# NewMegaMaths raw HTML has split markup; inspect relevant author occurrences only.
s=Path('data/original/html/sites.google.com__view__newmegamaths__agregation.html').read_text(errors='replace')
for m in re.finditer('Auliac',s,re.I):print('AULIAC',html.unescape(s[max(0,m.start()-350):m.end()+500]))
