#!/usr/bin/env python3
"""A7: enumerate malformed/partial ISBN witnesses, not checksum repair."""
import csv,json,hashlib,re,collections,subprocess
from pathlib import Path
raw=Path('../catalogue376-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='d249fbaf7d9fa227233e23d6764a9984743ba055b1928099b96034e8ddae6e24'
books={b['book_id']:b for b in json.loads(raw)['books']}
h={int(r['book_id']):r for r in csv.DictReader(Path('data/review/isbn-queue-376.csv').open()) if r['status']=='HOLD_CONCRET'};assert len(h)==1538
# Only numeric runs of plausible length; unlabelled malformed ISBN13 with 978/979/987 prefix.
pat=re.compile(r'(?<![\da-zA-Z])(?:97[89]|987)(?:[- .\u2011\u2013]?\d){6,12}(?![\da-zA-Z])',re.I)
label=re.compile(r'(?:isbn(?:\s*[- ]?1[03])?|ean(?:\s*13)?)[\s:;=“”"\']{0,6}((?:\d[- .\u2011\u2013]?){7,15}[\dXx]?)',re.I)
def norm(s):return re.sub(r'[^0-9X]','',s.upper())
def valid(s):
 if len(s)==10 and s[:9].isdigit():return sum((10-i)*(10 if x=='X' else int(x)) for i,x in enumerate(s))%11==0
 if len(s)==13 and s.isdigit() and s[:3] in ('978','979'):return sum((1 if i%2==0 else 3)*int(x) for i,x in enumerate(s))%10==0
 return False
def invalid_hits(s,explicit=False):
 cand={norm(m.group()) for m in pat.finditer(s)}|{norm(m.group(1)) for m in label.finditer(s)}
 if explicit and re.fullmatch(r'[\dXx\s.\u2011\u2013-]{7,30}',s.strip()):cand.add(norm(s))
 return sorted(n for n in cand if 7<=len(n)<=16 and not valid(n))
results=[];locs=collections.defaultdict(list)
def emit(i,layer,place,s,n):results.append((i,layer,place,n,' '.join(s.split())[:600],h.get(i,{}).get('title','')))
for i,r in h.items():
 for k in ('reason','evidence','prior_reason','prior_evidence'):
  for n in invalid_hits(r[k]):emit(i,'ledger',k,r[k],n)
 for loc in r['original_citations'].split('; '):
  f,_,n=loc.rpartition(':')
  if n.isdigit():locs[f].append((int(n),i))
coverage=[]
for file,rows in locs.items():
 for folder in ('csv','csv_repaired'):
  p=Path('data')/folder/file
  if not p.exists():continue
  table=list(csv.reader(p.open(encoding='utf-8-sig',errors='replace')));count=0
  for n,i in rows:
   if not 0<n<len(table):continue
   count+=1
   for j,s in enumerate(table[n]):
    explicit=j<len(table[0]) and bool(re.search('ISBN|EAN',table[0][j],re.I))
    for code in invalid_hits(s,explicit):emit(i,folder,f'{file}:{n}:{j}',s,code)
  coverage.append((folder,file,len(rows),count))
 # Search bibliographic archive for labelled ISBN/EAN; unlabelled numeric runs too noisy.
 stem=file.removesuffix('.csv')
 for ext in ('pdf','html'):
  p=Path('data/original')/ext/(stem+'.'+ext)
  if not p.exists():continue
  if ext=='pdf':
   z=subprocess.run(['pdftotext','-layout',str(p),'-'],capture_output=True,text=True,errors='replace');assert z.returncode==0
   t=z.stdout
  else:t=p.read_text(errors='replace')
  count=0
  for page,body in enumerate(t.split('\f'),1):
   lines=body.splitlines()
   for j,s in enumerate(lines):
    if not re.search(r'isbn|ean',s,re.I):continue
    for code in invalid_hits(s):
     context=' '.join(lines[max(0,j-2):j+3]);matches=[]
     for _,i in rows:
      title=h[i]['title'].strip().casefold()
      if len(title)>6 and title in context.casefold():matches.append(i)
     for i in matches or [0]:emit(i,ext,f'{p.name}:{page}:{j+1}',context,code)
     count+=1
  coverage.append((ext,p.name,len(rows),count))
with Path('logs/metadata/377_malformed_hits.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['book_id','layer','location','raw_normalized','context','title']);w.writerows(results)
with Path('logs/metadata/377_malformed_coverage.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['layer','file','citations','matched_rows_or_hits']);w.writerows(coverage)
print('HOLD',len(h),'source references',sum(map(len,locs.values())),'files',len(locs),'coverage',collections.Counter(x[0] for x in coverage),'hits',len(results),'layers',collections.Counter(x[1] for x in results),'matched IDs',len({x[0] for x in results if x[0]}))
for x in results:
 if x[0]:print(' | '.join(map(str,x)))
