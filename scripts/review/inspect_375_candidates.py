#!/usr/bin/env python3
"""A5: enumerate syntactically valid candidate identifiers in historical hold reasons."""
import csv,json,hashlib,re,collections
from pathlib import Path
raw=Path('../catalogue374-root.json').read_bytes()
assert hashlib.sha256(raw).hexdigest()=='39b989c949bec1288951d1cfa0b39a88b2cf1af7ea8045c87cea6452d6ad0dfb'
books={x['book_id']:x for x in json.loads(raw)['books']}
def isbn13(s):
 s=re.sub(r'[^0-9X]','',s.upper())
 if len(s)==10 and s[:9].isdigit() and sum((10-i)*(10 if x=='X' else int(x)) for i,x in enumerate(s))%11==0:
  s='978'+s[:9]
  s+=str((-sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s)))%10)
 if len(s)==13 and s.isdigit() and s[:3] in ('978','979') and sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s))%10==0:return s
 return None
occ=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn']:occ[isbn13(str(b['isbn']))].append(i)
rows=list(csv.DictReader(Path('data/review/isbn-queue-374.csv').open()))
holds=[r for r in rows if r['status']=='HOLD_CONCRET'];assert len(holds)==1548
pattern=r'(?<![0-9])(?:97[89](?:[- ]?\d){10}|\d(?:[- ]?\d){8}[- ]?[0-9Xx])(?![0-9])'
out=[]
for r in holds:
 found=sorted({n for m in re.finditer(pattern,' '.join(r[x] for x in ['reason','evidence','prior_reason','prior_evidence','identified_isbn'])) if (n:=isbn13(m.group()))})
 for n in found:
  out.append([r['book_id'],n,','.join(map(str,occ[n])),r['priority'],r['title'],r['authors'],r['publisher'],r['publication_year'],r['reason'],r['evidence']])
with Path('logs/metadata/375_candidate_occurrences.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['book_id','candidate','occupied','priority','title','authors','publisher','year','reason','evidence']);w.writerows(out)
print('holds',len(holds),'with candidates',len({x[0] for x in out}),'occurrences',len(out),'occupied',sum(bool(x[2]) for x in out),'unoccupied',sum(not x[2] for x in out),'unique unoccupied',len({x[1] for x in out if not x[2]}))
for x in out:
 if not x[2]: print(*x[:9],sep=' | ')
