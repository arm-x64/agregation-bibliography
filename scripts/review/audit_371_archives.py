#!/usr/bin/env python3
import csv,json,re,subprocess,unicodedata,html,collections,hashlib
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import unquote
base=Path('../bib-370-metadata'); out=Path('data/review')
q=list(csv.DictReader((base/'data/review/isbn-queue-370.csv').open()))
books={b['book_id']:b for b in json.load(open('../catalogue369-reviewed.json'))['books']};books[3167]['isbn']='9782225850172'
missing={i for i,b in books.items() if not b['isbn']}; assert len(missing)==1575
assert {int(r['book_id']) for r in q if r['status']=='HOLD_CONCRET'}==missing
# Scan explicitly bounded 10/13 digit forms; hyphenated/space-separated as well as URI path and filename.
pat=re.compile(r'(?<![\da-zA-Z])(?:97[89](?:[-\s]?\d){10}|\d(?:[-\s]?\d){8}[-\s]?[\dXx])(?![\da-zA-Z])')
def canon(v):
 s=re.sub(r'[^0-9Xx]','',v).upper()
 if len(s)==10 and sum((10-j)*(10 if x=='X' else int(x)) for j,x in enumerate(s))%11==0:
  s='978'+s[:9]; return s+str((-sum(int(x)*(1 if j%2==0 else 3) for j,x in enumerate(s)))%10)
 if len(s)==13 and s.startswith(('978','979')) and s.isdigit() and sum(int(x)*(1 if j%2==0 else 3) for j,x in enumerate(s))%10==0:return s
 return None
def hits(s):return sorted({(m.group(),isbn) for m in pat.finditer(html.unescape(unquote(s))) if (isbn:=canon(m.group()))})
occupied=collections.defaultdict(list)
for i,b in books.items():
 if b['isbn'] and canon(str(b['isbn'])):occupied[canon(str(b['isbn']))].append(i)
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
# Raw rows: match explicit source record number in both raw and repaired csv; no inferred positional compensation.
locations=collections.defaultdict(list)
for r in q:
 if int(r['book_id']) not in missing:continue
 for loc in r['original_citations'].split('; '):
  f,_,n=loc.rpartition(':');
  if n.isdigit():locations[f].append((int(n),r))
results=[]; missing_rows=[]; coverage=[]
def emit(layer,file,pos,raw,isbn,refs,context):
 results.append(dict(layer=layer,file=file,position=pos,raw=raw,isbn13=isbn,occupied=';'.join(map(str,occupied[isbn])),candidate_ids=';'.join(map(str,sorted(set(refs)))),context=' '.join(context.split())[:600]))
for name,locs in sorted(locations.items()):
 for folder in ('csv','csv_repaired'):
  p=base/'data'/folder/name
  if not p.exists():continue
  rows=list(csv.reader(p.open(encoding='utf-8-sig',errors='replace')));count=0
  for n,r in locs:
   if not 0<n<len(rows):missing_rows.append((folder,name,n,r['book_id']));continue
   count+=1
   for j,cell in enumerate(rows[n]):
    for raw,isbn in hits(cell):emit(folder,name,f'{n}:{j}',raw,isbn,[int(r['book_id'])],str(rows[n]))
  coverage.append((folder,name,len(rows)-1,len(locs),count))
# Archived original references: exact source name; parse document text and links without external requests.
class Parser(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.items=[];self.skip=0
 def handle_starttag(self,tag,attrs):
  if tag in ('script','style'):self.skip+=1
  if not self.skip:
   for k,v in attrs:
    if v and k in ('href','src','data-src','alt','title','data-isbn'): self.items.append((self.getpos()[0],f'{k}={v}'))
 def handle_endtag(self,tag):
  if tag in ('script','style') and self.skip:self.skip-=1
 def handle_data(self,data):
  if not self.skip and data.strip():self.items.append((self.getpos()[0],data.strip()))
def match(context,locs):
 context=norm(context);refs=[]
 for n,r in locs:
  title=norm(r['title']);names=[norm(a.strip().split()[-1]) for a in r['authors'].split(';') if a.strip()]
  if (len(title)>=9 and title in context and (not names or any(re.search(r'\b'+re.escape(a)+r'\b',context) for a in names if a))) or (len(title)>=18 and title in context):refs.append(int(r['book_id']))
 return refs
for name,locs in sorted(locations.items()):
 stem=name.removesuffix('.csv')
 for ext in ('html','pdf'):
  p=base/'data/original'/ext/(stem+'.'+ext)
  if not p.exists():continue
  if ext=='html':
   parser=Parser();parser.feed(p.read_text(errors='replace'));items=parser.items
   for j,(line,s) in enumerate(items):
    hs=hits(s)
    if hs:
     context=' '.join(t for _,t in items[max(0,j-5):j+6]);refs=match(context,locs)
     for raw,isbn in hs:emit('html',p.name,line,raw,isbn,refs,context)
   coverage.append(('html',p.name,len(items),len(locs),len(locs)))
  else:
   res=subprocess.run(['pdftotext','-layout',str(p),'-'],capture_output=True,text=True,errors='replace');assert res.returncode==0,(p,res.stderr)
   pages=res.stdout.split('\f');
   for page,body in enumerate(pages,1):
    lines=body.splitlines()
    for j,s in enumerate(lines):
     for raw,isbn in hits(s):
      context=' '.join(lines[max(0,j-2):j+3]);emit('pdf-text',p.name,f'{page}:{j+1}',raw,isbn,match(context,locs),context)
   urls=subprocess.run(['pdfinfo','-url',str(p)],capture_output=True,text=True,errors='replace');assert urls.returncode==0,(p,urls.stderr)
   for s in urls.stdout.splitlines()[1:]:
    for raw,isbn in hits(s):
     m=re.match(r'\s*(\d+)',s);page=int(m.group(1)) if m else 0;context=pages[page-1] if 0<page<=len(pages) else ''
     emit('pdf-url',p.name,page,raw,isbn,match(context,locs),s)
   coverage.append(('pdf',p.name,len(pages),len(locs),len(locs)))
with (out/'371_archive_hits.csv').open('w',newline='') as f:
 w=csv.DictWriter(f,fieldnames=['layer','file','position','raw','isbn13','occupied','candidate_ids','context']);w.writeheader();w.writerows(results)
with (out/'371_archive_coverage.csv').open('w',newline='') as f:
 w=csv.writer(f);w.writerow(['layer','file','source_rows_or_segments','citations','matched_or_scanned']);w.writerows(coverage)
print('Missing:',len(missing),'Citations:',sum(map(len,locations.values())),'Sources:',len(locations),'Coverage:',collections.Counter(c[0] for c in coverage),'out-of-range:',missing_rows)
print('Hits:',collections.Counter(r['layer'] for r in results),'Unoccupied with match:',sum(not r['occupied'] and bool(r['candidate_ids']) for r in results),'Unoccupied all:',sum(not r['occupied'] for r in results))
for r in results:
 if not r['occupied'] and (r['candidate_ids'] or r['layer'] in ('csv','csv_repaired','pdf-url')):print(r)
