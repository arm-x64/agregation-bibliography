#!/usr/bin/env python3
import csv,json,re,hashlib,collections,subprocess,unicodedata,difflib
from pathlib import Path
from html.parser import HTMLParser
class TableParser(HTMLParser):
 def __init__(self):super().__init__(convert_charrefs=True);self.rows=[];self.row=None;self.cell=None
 def handle_starttag(self,tag,attrs):
  if tag=="tr":self.row=[]
  elif tag in ("td","th") and self.row is not None:self.cell=[]
 def handle_data(self,s):
  if self.cell is not None:self.cell.append(s)
 def handle_endtag(self,tag):
  if tag in ("td","th") and self.cell is not None:self.row.append(" ".join(" ".join(self.cell).split()));self.cell=None
  elif tag=="tr" and self.row is not None:self.rows.append(self.row);self.row=None;self.cell=None
raw=Path('../catalogue383-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='0506b24fc4f41c715b39d0a48e448cd4079515e69355b32ca4a06e1a838327db'
qp=Path('data/review/isbn-queue-383.csv');assert hashlib.sha256(qp.read_bytes()).hexdigest()=='71d8bc00a6063e47dcbe15bfdd83b998d4357e222a77282c400dc958a357a5f2'
p=json.loads(raw);q={int(r['book_id']):r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1526

def norm(s):return ' '.join(re.findall('[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
def ratio(a,b):
 a,b=norm(a),norm(b)
 if not a or not b:return 0
 if a==b:return 1
 if a in b:return .93
 return difflib.SequenceMatcher(None,a,b).ratio()
refs=collections.defaultdict(list);allrefs=0
for s in p['sources']:
 if s['book_id'] not in q:continue
 allrefs+=1; name=s['source_filename']
 if 'malle-lyon' in name or 'bibli.htm--' in name:refs[name].append((s['book_id'],int(s['row'])))
lyp=Path('data/original/pdf/agregmaths.free.fr__doc__divers__malle-lyon.pdf');pdf=subprocess.run(['pdftotext','-layout',str(lyp),'-'],capture_output=True,text=True,check=True).stdout
assert 'MALLE de PARIS 2010' in pdf
ly=[];last_author=""
for pn,page in enumerate(pdf.split('\f'),1):
 ls=page.splitlines()
 for j,l in enumerate(ls):
  cells=[x.strip() for x in re.split(r'\s{2,}',l.strip()) if x.strip()]
  if len(cells)<2:continue
  # first column author; next title; possible final cote or count.
  title=cells[1];author=cells[0];author=last_author if not norm(author) else author;last_author=author; title=" ".join(cells[1:-1]) if len(cells)>2 else title;extra=' | '.join(cells[2:]);cont=[]
  # Include only a following single title-indented continuation, not a row with author/cote.
  if j+1<len(ls):
   nxt=ls[j+1];nc=re.split(r'\s{2,}',nxt.strip())
   if nxt.strip() and len(nc)==1 and len(nxt)-len(nxt.lstrip())>=len(l)-len(l.lstrip())+10 and not re.fullmatch('[A-Z]',nxt.strip()):cont.append(nxt.strip())
  ly.append((pn,j+1,author,title,extra,' '.join(cont),l,'\n'.join(ls[max(0,j-1):j+3])))
rows=[];counts=collections.Counter();
for name,rr in sorted(refs.items()):
 rawpath=Path('data/csv')/name;raws=list(csv.DictReader(rawpath.open(encoding='utf-8-sig',errors='replace')))
 if 'malle-lyon' in name:
  candidates=ly
 else:
  htmlpath=Path('data/original/html')/name.replace('.csv','.html');ht=htmlpath.read_bytes().decode('cp1252',errors='replace');assert 'session 2007' in ht
  parser=TableParser();parser.feed(ht);candidates=[]
  for j,cells in enumerate(parser.rows,1):
   if len(cells)<3:continue
   candidates.append((j,0,cells[0],cells[1],cells[2],'',' | '.join(cells),' | '.join(cells)))
 for i,n in rr:
  r=raws[n-1];t=r['title'];a=r.get('author','');b=q[i]
  scored=[]
  for z in candidates:
   tr=ratio(t,z[3]); ar=ratio(a,z[2]); at=set(norm(a).split()); oa=set(norm(z[2]).split()); tt=set(norm(t).split()); ot=set(norm(z[3]).split()); author_hit=bool({x for x in at if len(x)>3} & oa); token_recall=len(tt&ot)/max(1,len(tt)); tr=max(tr,token_recall*.9); score=tr*.83+ar*.07+(.10 if author_hit else 0); score-=.14 if {x for x in tt if x.isdigit()} - {x for x in ot if x.isdigit()} else 0
   scored.append((score,tr,ar,z,author_hit))
  scored.sort(key=lambda x:x[0],reverse=True);best,tr,ar,z,author_hit=scored[0];pn,ln,oa,ot,extra,cont,full,ctx=z
  # Extra title text relative to the raw citation; carry all evidence even when uncertain.
  orig_title=' '.join([ot,cont]).strip();new_tokens=[x for x in norm(orig_title).split() if x not in norm(t).split()]
  ambiguous=len(scored)>1 and scored[1][0]>best-.018
  status='candidate_high' if tr>=.90 and not ambiguous and author_hit else 'review_ambiguous' if ambiguous else 'review_low_match'
  if new_tokens:counts['extra_title_tokens']+=1
  if cont:counts['continuation']+=1
  counts[status]+=1;rows.append([i,name,n,t,a,b['title'],pn,ln,oa,orig_title,extra,' '.join(new_tokens),f'{best:.3f}',status,full,ctx,b['reason']])
with open('logs/metadata/384_holdings_rows.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','source','csv_row','raw_title','raw_author','current_title','pdf_page_or_html_tr','pdf_line','original_author','original_title_with_continuation','cote_or_publisher','extra_title_tokens','match_score','status','actual_row','adjacent_context','prior_reason']);w.writerows(rows)
print('all HOLD',len(q),'source refs',allrefs,'historic refs',len(rows),'unique ids',len({r[0] for r in rows}),'sources',len(refs),'counts',dict(counts));print('per source', {k:len(v) for k,v in refs.items()})
for r in rows:
 if r[11] or r[13]!='candidate_high':print('|'.join(map(str,[r[0],r[1].split('--')[-1],r[2],r[3],r[8],r[9],r[10],r[11],r[13],r[-1]])))
