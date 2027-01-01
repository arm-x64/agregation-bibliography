#!/usr/bin/env python3
"""Scan reference archives for non-ISBN identifiers, including annotated PDF URLs."""
import csv,json,re,subprocess,unicodedata,html,collections,hashlib,sys
from pathlib import Path
from html.parser import HTMLParser
from urllib.parse import unquote
base=Path(sys.argv[1]);raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=="ac27db219bb37a71b3514078ccaf1ee931792a9805a85bf5528000de483074e3"
q={int(r['book_id']):r for r in csv.DictReader((base/'data/review/isbn-queue-378.csv').open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1535
pats={
 'DOI':re.compile(r'(?<![a-z0-9])10\.\d{4,9}/[^\s,;|<>\]"\']+',re.I),
 'PPN':re.compile(r'(?:\bPPN\s*[:=]?\s*|sudoc\.fr/(?:[A-Za-z]+/)*)(\d{8}[\dX])\b',re.I),
 'BNF':re.compile(r'(?<!\w)(?:ark:/12148/)?(cb\d{8}[\da-z])\b',re.I),
 'ARK':re.compile(r'ark:/\d{5,}/[^\s,;|<>\])"\']+',re.I),
 'OCLC':re.compile(r'(?:\bOCLC\s*(?:no\.?|number|#|:|=)?\s*|worldcat\.org/(?:oclc|title)/)(\d{5,12})\b',re.I),
 'LCCN':re.compile(r'(?:\bLCCN\s*[:=]?\s*|lccn\.loc\.gov/)([a-z]{0,3}\d{7,12})\b',re.I),
 'OLID':re.compile(r'\b(OL\d{3,10}[MW])\b',re.I),
 'DNB':re.compile(r'(?:d-nb\.info/|\bDNB\s*[:=]?\s*)(\d{8,11}[Xx]?)\b',re.I),
 'NLA':re.compile(r'(?:\bnla\.cat-vn|catalogue\.nla\.gov\.au/(?:catalog|Record)/)(\d{5,10})\b',re.I)}
def hits(s):
 s=html.unescape(unquote(s));return [(k,(m.group(1) if m.lastindex else m.group()).rstrip('.:)').lower()) for k,p in pats.items() for m in p.finditer(s)]
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
locations=collections.defaultdict(list)
for i,r in q.items():
 for loc in r['original_citations'].split('; '):
  name,_,n=loc.rpartition(':')
  if n.isdigit():locations[name].append((i,r))
class Parser(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.items=[];self.skip=0
 def handle_starttag(self,tag,attrs):
  if tag in ('script','style'):self.skip+=1
  if not self.skip:
   for k,v in attrs:
    if v and k in ('href','src','data-src','alt','title','identifier','itemprop','content'):self.items.append((self.getpos()[0],f'{k}={v}'))
 def handle_endtag(self,tag):
  if tag in ('script','style') and self.skip:self.skip-=1
 def handle_data(self,data):
  if not self.skip and data.strip():self.items.append((self.getpos()[0],data.strip()))
def match(context,locs):
 ctx=norm(context);refs=[]
 for i,r in locs:
  title=norm(r['title']);names=[norm(a.strip().split()[-1]) for a in r['authors'].split(';') if a.strip()]
  if (len(title)>=9 and title in ctx and any(re.search(r'\b'+re.escape(a)+r'\b',ctx) for a in names if a)) or (len(title)>=18 and title in ctx):refs.append(i)
 return sorted(set(refs))
out=[];cov=[];errors=[]
def emit(layer,p,pos,s,context,locs):
 for kind,code in hits(s):
  refs=match(context,locs)
  out.append([layer,p.name,pos,kind,code,';'.join(map(str,refs)),' '.join(context.split())[:600]])
for name,locs in sorted(locations.items()):
 stem=name.removesuffix('.csv')
 for ext in ('html','xhtml','pdf'):
  p=base/'data/original'/('html' if ext=='xhtml' else ext)/(stem+'.'+ext)
  if not p.exists():continue
  if ext!='pdf':
   parser=Parser();parser.feed(p.read_text(errors='replace'));items=parser.items
   for j,(line,s) in enumerate(items):
    if hits(s):emit(ext,p,line,s,' '.join(t for _,t in items[max(0,j-5):j+6]),locs)
   cov.append((ext,p.name,len(items),len(locs)))
  else:
   res=subprocess.run(['pdftotext','-layout',str(p),'-'],capture_output=True,text=True,errors='replace')
   if res.returncode:errors.append((p.name,'text',res.returncode));continue
   pages=res.stdout.split('\f')
   for page,body in enumerate(pages,1):
    lines=body.splitlines()
    for j,s in enumerate(lines):
     if hits(s):emit('pdf-text',p,f'{page}:{j+1}',s,' '.join(lines[max(0,j-2):j+3]),locs)
   urls=subprocess.run(['pdfinfo','-url',str(p)],capture_output=True,text=True,errors='replace')
   if urls.returncode:errors.append((p.name,'url',urls.returncode));continue
   for s in urls.stdout.splitlines()[1:]:
    if not hits(s):continue
    m=re.match(r'\s*(\d+)',s);page=int(m.group(1)) if m else 0
    context=pages[page-1] if 0<page<=len(pages) else ''
    emit('pdf-url',p,page,s,context,locs)
   cov.append(('pdf',p.name,len(pages),len(locs)))
with Path('logs/metadata/379_archive_identifiers.tsv').open('w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['layer','file','position','type','identifier','possible_ids','context']);w.writerows(out)
with Path('logs/metadata/379_archive_identifier_coverage.tsv').open('w') as f:csv.writer(f,delimiter='\t').writerows(cov)
print('coverage',dict(collections.Counter(x[0] for x in cov)),'sources',len(locations),'errors',errors,'hits',len(out),'matched',sum(bool(x[5]) for x in out),'types',dict(collections.Counter(x[3] for x in out)))
for x in out:
 print(' | '.join(map(str,x)))
