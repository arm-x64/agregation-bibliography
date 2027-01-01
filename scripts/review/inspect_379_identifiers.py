#!/usr/bin/env python3
"""B9: inspect non-ISBN authority identifiers in each remaining citation and ledger."""
import csv,json,hashlib,re,collections,sys,unicodedata
from pathlib import Path
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3"
c=json.loads(raw);books={x['book_id']:x for x in c['books']}
queue={int(r['book_id']):r for r in csv.DictReader((base/'data/review/isbn-queue-378.csv').open()) if r['status']=='HOLD_CONCRET'};assert len(queue)==1535
assert all(books[i]['isbn'] is None for i in queue)
print('source structure',type(c['sources']).__name__,list(c['sources'][0]) if isinstance(c['sources'],list) else list(c['sources'])[:10])
patterns={
'DOI':re.compile(r'(?<![a-z0-9])10\.\d{4,9}/[^\s,;|<>\])"\']+',re.I),
'PPN':re.compile(r'(?:\bPPN\s*[:=]?\s*|sudoc\.fr/(?:[A-Za-z]+/)*)(\d{8}[\dX])\b',re.I),
'BNF':re.compile(r'(?<!\w)(?:ark:/12148/)?(cb\d{8}[\da-z])\b',re.I),
'ARK':re.compile(r'ark:/\d{5,}/[^\s,;|<>\])"\']+',re.I),
'OCLC':re.compile(r'(?:\bOCLC\s*(?:no\.?|number|#|:|=)?\s*|worldcat\.org/(?:oclc|title)/)(\d{5,12})\b',re.I),
'LCCN':re.compile(r'(?:\bLCCN\s*[:=]?\s*|lccn\.loc\.gov/)([a-z]{0,3}\d{7,12})\b',re.I),
'NLA':re.compile(r'(?:\bnla\.cat-vn|catalogue\.nla\.gov\.au/(?:catalog|Record)/)(\d{5,10})\b',re.I),
'OLID':re.compile(r'\b(OL\d{3,10}[MW])\b',re.I),
'DNB':re.compile(r'(?:d-nb\.info/|\bDNB\s*[:=]?\s*)(\d{8,11}[Xx]?)\b',re.I),
'REBIUN':re.compile(r'(?:rebiun[^\s]+[?&](?:id|record)=)(\d+)',re.I)}
out=[];coverage=collections.Counter();cit=collections.defaultdict(list)
def extract(i,layer,place,s):
 for kind,pat in patterns.items():
  for m in pat.finditer(s):
   code=(m.group(1) if m.lastindex else m.group()).rstrip('.:').lower()
   if kind=='DOI' and '10.' in code:
    code=code.split('10.',1)[1];code='10.'+code
   out.append((i,layer,place,kind,code,books[i]['title'],queue[i]['reason'],s[max(0,m.start()-90):m.end()+90].replace('\r',' ').replace('\n',' ')))
for i,r in queue.items():
 for k in ('reason','evidence','prior_reason','prior_evidence'):extract(i,'ledger',k,r[k])
 for ref in r['original_citations'].split('; '):
  name,_,n=ref.rpartition(':')
  if n.isdigit():cit[name].append((i,int(n)))
  else:coverage['unparsed_citations']+=1
for source in c['sources']:
 if not isinstance(source,dict):continue
 i=source.get('book_id')
 if i not in queue:continue
 coverage['projection_rows']+=1
 for k,v in source.items():
  if isinstance(v,str):extract(i,'projection',k,v)
for name,rows in cit.items():
 for folder in ('csv','csv_repaired'):
  p=base/'data'/folder/name
  if not p.exists():continue
  t=list(csv.reader(p.open(encoding='utf-8-sig',errors='replace')))
  for i,n in rows:
   if not 0<n<len(t):coverage['missing_rows']+=1;continue
   coverage[folder]+=1
   for j,s in enumerate(t[n]):extract(i,folder,f'{name}:{n}:{j}',s)
out=list(dict.fromkeys(out))
with Path('logs/metadata/379_identifiers.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['book_id','layer','location','type','identifier','title','hold_reason','context']);w.writerows(sorted(out))
print('HOLD',len(queue),'source references',sum(map(len,cit.values())),'files',len(cit),'coverage',dict(coverage),'hits',len(out),'distinct IDs',len({x[0] for x in out}))
print('type',dict(collections.Counter(x[3] for x in out)),'layer',dict(collections.Counter(x[1] for x in out)))
ledger={(x[0],x[3],x[4]) for x in out if x[1]=='ledger'}
others={(x[0],x[3],x[4]) for x in out if x[1]!='ledger'}
print('ledger distinct',len(ledger),'other distinct',len(others),'other not in ledger',len(others-ledger))
for k in sorted(others-ledger):
 a=[x for x in out if (x[0],x[3],x[4])==k and x[1]!='ledger']
 print(' | '.join(map(str,a[0])))
print('ledger identifiers not directly in source:')
for k in sorted(ledger-others):
 a=next(x for x in out if (x[0],x[3],x[4])==k)
 print(' | '.join(map(str,a)))
