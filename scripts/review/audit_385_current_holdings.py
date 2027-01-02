#!/usr/bin/env python3
import csv,json,re,hashlib,collections,subprocess,unicodedata,difflib
from pathlib import Path
raw=Path('../catalogue384-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='2cefadfee95d01d88e6e3fec47e58a13658bdde8a46aa8da1865df608cdac348'
qp=Path('data/review/isbn-queue-384.csv');assert hashlib.sha256(qp.read_bytes()).hexdigest()=='8a1f0ee9da89a6daccb31983769d95dd44e535ab50668a9638aea1f8773f3f8c'
p=json.loads(raw);q={int(r['book_id']):r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1525
names=['agreg.org__data__uploads__rapports__rapport_2026.csv','irems.u-paris.fr__bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges.csv','irems.u-paris.fr__bibliographie-pour-lagregation-de-mathematiques-preparation-a-loral.csv','cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.csv']
def norm(s):return ' '.join(re.findall('[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',s.casefold()) if not unicodedata.combining(c))))
refs=collections.defaultdict(list);allrefs=0
for s in p['sources']:
 if s['book_id'] not in q:continue
 allrefs+=1;name=s['source_filename']
 if name in names:refs[name].append((s['book_id'],int(s['row'])))
qual=re.compile(r'\b(?:\d+(?:e|ème|eme|nd|rd|th)\s+(?:édition|edition|tirage)|(?:édition|edition)\s+(?:entièrement|revue|augmentée|corrigée|revised)|(?:tome|volume|vol\.|partie|niveau)\s*\d+|\d{2,4}\s+(?:exercices|problèmes|leçons)|(?:19|20)\d{2}|\d+\s*(?:ex\.|exemplaires)|(?:imprimés?|ebooks?|numériques?))\b',re.I)
rows=[];counts=collections.Counter();coverage=[]
for name,rr in sorted(refs.items()):
 rawpath=Path('data/csv')/name;isjury=name==names[0];data=list(csv.DictReader(rawpath.open(encoding='utf-8-sig',errors='replace'),delimiter=';' if isjury else ','))
 pdf=Path('data/original/pdf')/name.replace('.csv','.pdf');body=subprocess.run(['pdftotext','-layout',str(pdf),'-'],capture_output=True,text=True,check=True).stdout
 blocks=[]; pages=body.split('\f')
 for pn,page in enumerate(pages,1):
  # Jury table assembled from blank-separated rows; IREMS and CY printed page blocks with local context.
  if isjury and not 153<=pn<=187:continue
  ls=page.splitlines();start=0
  for j,l in enumerate(ls+['']):
   if not l.strip():
    if start<j:
     txt='\n'.join(ls[start:j]);blocks.append((pn,start+1,txt,txt))
    start=j+1
  if not isjury:
   for j,l in enumerate(ls):
    if l.strip():blocks.append((pn,j+1,l,'\n'.join(ls[max(0,j-1):j+3])))
 coverage.append([name,len(rr),len(pages),len(blocks)])
 for i,n in rr:
  d=data[n-1];t=d.get('Titre et tomes') if isjury else d.get('title');a=d.get('Auteurs') if isjury else d.get('author');r=q[i];a=a or r['authors'];t=t or r['title'];tn=norm(t);tt=set(tn.split());at={x for x in norm(a).split() if len(x)>3};scored=[]
  for pn,ln,txt,ctx in blocks:
   cn=norm(ctx);ct=set(cn.split());author=bool(at&ct);recall=len(tt&ct)/max(1,len(tt)); exact=tn in cn
   score=(1 if exact else recall*.95)+(.15 if author else 0)-.12*len({x for x in tt if x.isdigit()}-ct)
   scored.append((score,exact,author,pn,ln,txt,ctx))
  scored.sort(reverse=True);best,exact,author,pn,ln,txt,ctx=scored[0];amb=len(scored)>1 and scored[1][0]>best-.01 and (scored[1][3],scored[1][4])!=(pn,ln)
  rawstr=' | '.join(str(v) for v in d.values());rawq={norm(x) for x in qual.findall(rawstr)};fullq=qual.findall(ctx);new=[x for x in fullq if norm(x) not in rawq];status='strong_candidate' if best>=1.04 and author and not amb else 'ambiguous_candidate' if amb else 'weak_candidate';counts[status]+=1;counts['new_qualifier']+=bool(new)
  rows.append([i,name,n,t,a,r['title'],pn,ln,f'{best:.3f}',status,'; '.join(new),rawstr,ctx,r['reason']])
with open('logs/metadata/385_current_holdings.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','source','csv_row','raw_title','raw_author','current_title','pdf_page','line','candidate_score','status','added_qualifiers','raw_fields','actual_block','prior_reason']);w.writerows(rows)
with open('logs/metadata/385_current_holdings_coverage.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['source','HOLD_refs','PDF_pages','blocks']);w.writerows(coverage)
print('all HOLD',len(q),'source refs',allrefs,'current refs',len(rows),'unique ids',len({r[0] for r in rows}),'sources',len(refs),'counts',dict(counts));print(coverage)
for r in rows:
 if r[10]:print('|'.join(map(str,[r[0],r[1],r[2],r[3],r[6],r[7],r[9],r[10],r[-1]])))
