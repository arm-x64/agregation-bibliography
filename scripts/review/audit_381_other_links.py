#!/usr/bin/env python3
"""B11: exact title/author anchors of complementary original URLs not in B10."""
import csv,json,re,subprocess,unicodedata,html,collections,hashlib,sys
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import unquote,urlsplit
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="89cd8680bd4fd3e6d5b00ed639446af9db9297e79a3b5c98881785d88ee096a9"
q={int(r['book_id']):r for r in csv.DictReader((base/'data/review/isbn-queue-380.csv').open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1529
locs=collections.defaultdict(list);counts=collections.Counter();coverage=[];out=[]
for i,r in q.items():
 for ref in r['original_citations'].split('; '):
  name,_,n=ref.rpartition(':')
  if n.isdigit():locs[name].append((i,int(n),r))
prior={r['url'].split('?')[0] for r in csv.DictReader((base/'logs/metadata/380_source_links_public.tsv').open(),delimiter='\t')}
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',html.unescape(unquote(s)).casefold()) if not unicodedata.combining(c))))
def urlbase(u):return html.unescape(u).split('?')[0]
def match(s,rows,short=False):
 s=norm(s);refs=[]
 for i,n,r in rows:
  t=norm(r['title']);a=[norm(x.strip().split()[-1]) for x in r['authors'].split(';') if x.strip()]
  if len(t)>=9 and (s==t or (t in s and (len(t)>18 or any(re.search(r'\b'+re.escape(x)+r'\b',s) for x in a if x)))):
   refs.append(i)
 return sorted(set(refs))
class Links(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.href=None;self.anchor=[];self.items=[];self.skip=0
 def handle_starttag(self,tag,attrs):
  if tag in ('script','style'):self.skip+=1
  if self.skip:return
  a=dict(attrs)
  if tag=='a':self.href=a.get('href','');self.anchor=[]
  if tag=='img' and self.href:self.anchor.append(a.get('alt',''))
 def handle_endtag(self,tag):
  if tag in ('script','style') and self.skip:self.skip-=1
  if not self.skip and tag=='a' and self.href is not None:
   self.items.append((self.getpos()[0],self.href,' '.join(self.anchor)));self.href=None
 def handle_data(self,data):
  if not self.skip and self.href is not None:self.anchor.append(data.strip())
urls=re.compile(r'https?://[^\s<>"\]\)]+',re.I)
def emit(kind,p,pos,u,anchor,rows,exact=None):
 u=urlbase(u)
 if not u.startswith(('http://','https://')):counts[kind,'relative']+=1;return
 counts[kind,'absolute']+=1
 if u in prior:counts[kind,'B10']+=1;return
 if re.match(r'https?://agreg-maths\.fr/livres/(?:\d+|new)/?$',u):counts[kind,'local_work']+=1;return
 # ISBN and explicit authority IDs already audited. Accept known valid numeric link only as already covered.
 if re.search(r'(?<!\d)97[89](?:[- .]?\d){10}(?!\d)|10\.\d{4,9}/|ark:/|sudoc\.fr/\d{9}|\bcb\d{8}[a-z0-9]\b',u,re.I):counts[kind,'prior_numeric']+=1;return
 refs=exact if exact is not None else match(anchor+' '+unquote(urlsplit(u).path).replace('/',' '),rows)
 if not refs:counts[kind,'unmatched']+=1;return
 counts[kind,'matched']+=1
 out.append([kind,p.name,pos,u,' '.join(anchor.split())[:300],';'.join(map(str,refs))])
for name,rows in sorted(locs.items()):
 for folder in ('csv','csv_repaired'):
  p=base/'data'/folder/name
  if not p.exists():continue
  t=list(csv.reader(p.open(encoding='utf-8-sig',errors='replace')))
  for i,n,r in rows:
   if not 0<n<len(t):continue
   for j,s in enumerate(t[n]):
    for u in urls.findall(s):emit(folder,p,f'{n}:{j}',u,'',rows,[i])
  coverage.append([folder,p.name,len(rows)])
 for ext in ('html','xhtml','pdf'):
  p=base/'data/original'/('html' if ext=='xhtml' else ext)/(name.removesuffix('.csv')+'.'+ext)
  if not p.exists():continue
  if ext!='pdf':
   z=Links();z.feed(p.read_text(errors='replace'))
   for pos,u,a in z.items:emit(ext,p,pos,u,a,rows)
   coverage.append([ext,p.name,len(z.items)])
  else:
   r=subprocess.run(['pdfinfo','-url',str(p)],capture_output=True,text=True,errors='replace');assert r.returncode==0
   for s in r.stdout.splitlines()[1:]:
    for u in urls.findall(s):emit('pdf_annotation',p,s.split()[0],u,'',rows)
   coverage.append([ext,p.name,len(r.stdout.splitlines())-1])
out=list(dict.fromkeys(tuple(x) for x in out))
with Path('logs/metadata/381_other_links.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(['layer','file','position','url_no_query','anchor','possible_ids']);w.writerows(out)
with Path('logs/metadata/381_other_links_coverage.tsv').open('w') as f:csv.writer(f,delimiter='\t',lineterminator='\n').writerows(coverage)
print('holds',len(q),'refs',sum(map(len,locs.values())),'coverage',dict(collections.Counter(x[0] for x in coverage)))
print('counts',dict(counts))
print('matched',len(out),'distinct base URLs',len({x[3] for x in out}),'IDs',len({i for x in out for i in x[5].split(';') if i}))
for x in out:print(' | '.join(map(str,x)))
