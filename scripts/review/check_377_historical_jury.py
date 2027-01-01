#!/usr/bin/env python3
"""Read official 2020 common-library inventory: malformed ISBN only, with row context."""
import re,csv,json,unicodedata,collections
from pathlib import Path
lines=Path('../jury2020-7064.txt').read_text(errors='replace').splitlines()
def valid13(x):return len(x)==13 and x.startswith(('978','979')) and sum((1 if j%2==0 else 3)*int(n) for j,n in enumerate(x))%10==0
h=[r for r in csv.DictReader(Path('data/review/isbn-queue-376.csv').open()) if r['status']=='HOLD_CONCRET']
n=lambda s: ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
count=0;bad=[]
for j,s in enumerate(lines):
 m=re.search(r'ISBN\s*[:=]?\s*(\d[\d -]{6,23})',s,re.I)
 if not m:continue
 raw=re.sub('[^0-9]','',m.group(1));count+=1
 if len(raw)==10 and sum((10-i)*int(x) for i,x in enumerate(raw))%11==0:continue
 if valid13(raw):continue
 context=' | '.join(lines[max(0,j-2):j+2]);cn=n(context)
 same=[r['book_id'] for r in h if r['authors'] and any(re.search(r'\b'+re.escape(n(a.strip().split()[-1]))+r'\b',cn) for a in r['authors'].split(';') if len(a.strip().split()[-1])>=4)]
 bad.append((j+1,raw,context,','.join(same)))
print('ISBN-labelled lines',count,'malformed',len(bad))
for x in bad:print(*x,sep=' | ')
