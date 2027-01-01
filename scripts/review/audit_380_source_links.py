#!/usr/bin/env python3
"""B10: archived original book-specific hyperlinks without ISBN / known authority ID."""
import csv,json,re,subprocess,unicodedata,html,collections,hashlib,sys
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import unquote,urlsplit
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="22ff5a82d3a45c6a639dd242fc678b16da33f6223f104f5c68c68af61cf69207"
q={int(r['book_id']):r for r in csv.DictReader((base/'data/review/isbn-queue-379.csv').open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1533
locations=collections.defaultdict(list)
for i,r in q.items():
 for loc in r['original_citations'].split('; '):
  name,_,n=loc.rpartition(':')
  if n.isdigit():locations[name].append((i,int(n),r))
isbn_re=re.compile(r'(?<!\d)(?:97[89](?:[- .]?\d){10}|\d(?:[- .]?\d){8}[- .]?[0-9Xx])(?!\d)')
auth_re=re.compile(r'10\.\d{4,9}/|sudoc\.fr/\d{9}|\bcb\d{8}[a-z0-9]\b|ark:/|worldcat\.org/oclc/|lccn\.loc\.gov/|\bOL\d+[MW]\b|(?:^|/)(?:isbn|isbn2ppn)/',re.I)
url_re=re.compile(r'https?://[^\s<>"\]\)]+',re.I)
book_re=re.compile(r'(?:amazon\.|amzn\.to|fnac\.|decitre\.|eyrolles\.|mollat\.|abebooks\.|chasse-aux-livres|editions?[-.]|editeur|dunod\.|ellipses\.|cassini\.fr|calvage|deboeck|h-k\.fr|hermann|springer\.|wiley\.|cambridge\.|oup\.|taylorfrancis\.|routledge\.|crcpress\.|numilog\.|books\.google\.|pearson\.|press\.|presses|edp-sciences|\.com/(?:book|ebook|livre|ouvrage)|/(?:livres?|books?|ebooks?|ouvrages?|catalog/book)/|/product/|/catalogue/)',re.I)
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
def cleanurl(u):return html.unescape(unquote(u)).strip().rstrip('.,;')
def qualifier(u):
 u=cleanurl(u)
 if not u.startswith(('https://','http://')):return 'other'
 p=urlsplit(u)
 if re.search(r'(?:^|\.)agreg-maths\.fr$',p.netloc,re.I) and re.fullmatch(r'/livres/\d+/?',p.path):return 'local_work'
 if isbn_re.search(u):return 'numeric'
 if auth_re.search(u):return 'authority'
 if not book_re.search(u):return 'other'
 if p.path in ('','/'):return 'generic'
 if re.search(r'/(?:search|recherche|search-results|rechercher)([?/#]|$)|[?&](?:q|query|search)=',u,re.I):return 'generic'
 return 'book_link'
def match(ctx,locs):
 ctx=norm(ctx);refs=[]
 for i,n,r in locs:
  title=norm(r['title']);names=[norm(a.strip().split()[-1]) for a in r['authors'].split(';') if a.strip()]
  if len(title)>=8 and title in ctx and (len(title)>=18 or any(re.search(r'\b'+re.escape(a)+r'\b',ctx) for a in names if a)):refs.append(i)
 return sorted(set(refs))
class Parser(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.items=[];self.skip=0
 def handle_starttag(self,tag,attrs):
  if tag in ('script','style'):self.skip+=1
  if not self.skip:
   for k,v in attrs:
    if v and k in ('href','alt','title','content','data-href'):self.items.append((self.getpos()[0],k,v))
 def handle_endtag(self,tag):
  if tag in ('script','style') and self.skip:self.skip-=1
 def handle_data(self,data):
  if not self.skip and data.strip():self.items.append((self.getpos()[0],'text',data.strip()))
out=[];cov=[];errors=[];counts=collections.Counter()
def emit(layer,p,pos,u,ctx,locs,exact=None):
 u=cleanurl(u);kind=qualifier(u);counts[(layer,kind)]+=1
 if kind!='book_link':return
 refs=exact if exact is not None else match(ctx+' '+u,locs)
 prior=[i for i in refs if any(u in cleanurl(q[i][k]) for k in ('reason','evidence','prior_reason','prior_evidence'))]
 out.append([layer,p.name,pos,u,';'.join(map(str,refs)),';'.join(map(str,prior)),' '.join(ctx.split())[:600]])
for name,locs in sorted(locations.items()):
 for folder in ('csv','csv_repaired'):
  p=base/'data'/folder/name
  if not p.exists():continue
  rows=list(csv.reader(p.open(encoding='utf-8-sig',errors='replace')))
  for i,n,r in locs:
   if not 0<n<len(rows):errors.append((folder,p.name,n));continue
   for j,s in enumerate(rows[n]):
    for u in url_re.findall(s):emit(folder,p,f'{n}:{j}',u,str(rows[n]),locs,[i])
  cov.append((folder,p.name,len(rows),len(locs)))
 stem=name.removesuffix('.csv')
 for ext in ('html','xhtml','pdf'):
  p=base/'data/original'/('html' if ext=='xhtml' else ext)/(stem+'.'+ext)
  if not p.exists():continue
  if ext!='pdf':
   parser=Parser();parser.feed(p.read_text(errors='replace'));items=parser.items
   for j,(line,k,s) in enumerate(items):
    if k not in ('href','data-href','content','text'):continue
    for u in url_re.findall(s):
     emit(ext,p,line,u,' '.join(t for _,_,t in items[max(0,j-4):j+7]),locs)
   cov.append((ext,p.name,len(items),len(locs)))
  else:
   res=subprocess.run(['pdftotext','-layout',str(p),'-'],capture_output=True,text=True,errors='replace')
   if res.returncode:errors.append((p.name,'text',res.returncode));continue
   pages=res.stdout.split('\f')
   for page,body in enumerate(pages,1):
    lines=body.splitlines()
    for j,s in enumerate(lines):
     for u in url_re.findall(s):emit('pdf-text',p,f'{page}:{j+1}',u,' '.join(lines[max(0,j-2):j+3]),locs)
   urls=subprocess.run(['pdfinfo','-url',str(p)],capture_output=True,text=True,errors='replace')
   if urls.returncode:errors.append((p.name,'url',urls.returncode));continue
   for s in urls.stdout.splitlines()[1:]:
    m=re.match(r'\s*(\d+)',s);page=int(m.group(1)) if m else 0
    body=pages[page-1] if 0<page<=len(pages) else ''
    for u in url_re.findall(s):
     # Link annotation page-level context is only a possible association. Do not equate all titles on a page to the target.
     emit('pdf-url',p,page,u,body,locs)
   cov.append(('pdf',p.name,len(pages),len(locs)))
out=list(dict.fromkeys(tuple(x) for x in out))
with Path('logs/metadata/380_source_links.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['layer','file','position','url','possible_ids','already_evidenced_ids','context']);w.writerows(out)
with Path('logs/metadata/380_source_link_coverage.tsv').open('w') as f:csv.writer(f,delimiter='\t').writerows(cov)
print('HOLD',len(q),'source refs',sum(map(len,locations.values())),'coverage',dict(collections.Counter(x[0] for x in cov)),'errors',errors)
print('link classification',dict(counts))
print('book_link',len(out),'distinct URLs',len({x[3] for x in out}),'with IDs',sum(bool(x[4]) for x in out),'IDs',len({i for x in out for i in x[4].split(';') if i}))
for x in out:
 print(' | '.join(map(str,x)))
