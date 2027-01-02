#!/usr/bin/env python3
"""Audit archived bibliography entries, scoped to exact source citations; no network access."""
import collections,csv,hashlib,json,re,sys,unicodedata
from pathlib import Path
from lxml import html
base=Path(sys.argv[1]); raw=Path(sys.argv[2]).read_bytes()
assert hashlib.sha256(raw).hexdigest()=='2cefadfee95d01d88e6e3fec47e58a13658bdde8a46aa8da1865df608cdac348'
qp=base/'data/review/isbn-queue-384.csv';assert hashlib.sha256(qp.read_bytes()).hexdigest()=='8a1f0ee9da89a6daccb31983769d95dd44e535ab50668a9638aea1f8773f3f8c'
q={int(r['book_id']):r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'}; assert len(q)==1525
p=json.loads(raw);refs=collections.defaultdict(list)
for s in p['sources']:
 if s['book_id'] in q:refs[s['source_filename']].append((s['book_id'],int(s['row'])))
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',''.join(c for c in unicodedata.normalize('NFKD',str(s).casefold()) if not unicodedata.combining(c))))
def clean(s):return ' '.join(str(s).split()).replace('\x00','')
qual=re.compile(r'\b(?:1[5-9]\d{2}|20[012]\d|(?:[1-9]|1\d)(?:e|eme|er|ere|nd|rd|th|st)\s+(?:edition|ed|printing)|(?:edition|ed|tome|volume|vol|part|reprint|reimpression|tirage|isbn)\s+(?:[0-9]+|[ivx]+)|(?:revised|augmented|augmentee|corrigee|corrige|revue|broche|relie|paperback|hardback|hardcover|softcover|ebook|numerique|print|papier)|(?:springer|dunod|ellipses|cassini|masson|hermann|vuibert|wiley|cambridge|oxford|pearson|de boeck|birkhauser|gallimard))\b')
def sig(s):return set(qual.findall(norm(s)))
coverage=[];out=[];counts=collections.Counter(); matched_ids=set()
for file in sorted((base/'data/original/html').glob('*.*html')):
 name=file.stem+'.csv';name=name.replace('agreg.skyost.eu','agreg.skyhost.eu'); rr=refs.get(name,[])
 doc=html.fromstring(file.read_bytes());nodes=[]
 for n in doc.xpath('//tr|//li|//p|//article|//dd|//dt|//td|//div|//section|//h2|//h3|//h4|//a|//span|//font|//b|//em|//cite|//figcaption'):
  if any(a.tag in ('script','style','noscript','nav','footer','header') for a in n.iterancestors()):continue
  # exact structural node, not arbitrary line-neighbours. Attributes only title/alt/itemprop, no URLs or hidden tokens.
  visible=clean(' '.join(n.xpath('.//text()[not(ancestor::script or ancestor::style or ancestor::noscript)]')))
  attrs=clean(' '.join(n.xpath('.//@title | .//@alt')))
  if not visible or len(visible)>900 or len(attrs)>900:continue
  joined=clean(visible+' '+attrs); nt=norm(joined)
  if not nt:continue
  nodes.append((n,visible,attrs,nt,sig(joined)))
 per=collections.Counter();rawrows=list(csv.DictReader((base/'data/csv'/name).open(encoding='utf-8-sig',errors='replace'))) if rr else []
 for i,k in rr:
  assert 0<k<=len(rawrows),(name,k,len(rawrows));r=rawrows[k-1];b=q[i]
  tt={norm(r.get('title','')),norm(b['title'])}-{''};tt={t for t in tt if len(t)>=5};
  authors={t for t in norm(r.get('author','')+' '+b['authors']).split() if len(t)>=4};
  known=sig(' '.join(str(s) for s in r.values())+' '+' '.join(b[f] for f in ('title','authors','publisher','publication_year','edition_label','volume')))
  matches=[]
  for n,v,a,nt,qs in nodes:
   mt=[t for t in tt if re.search(r'\b'+re.escape(t)+r'\b',nt)]
   if not mt:
    tokens=set(max(tt,key=len).split()) if tt else set(); overlap=len(tokens & set(nt.split()));
    if not tokens or overlap/max(1,len(tokens))<.70 or len(tokens)<2 or not (authors & set(nt.split())):continue
    mt=[max(tt,key=len)]
   author=bool(authors & set(nt.split()));ex=max(map(len,mt));new=qs-known
   # title-only exact leaf is useful coverage, never proof of same author/edition
   matches.append((n,v,a,nt,new,author,ex))
  if not matches:per['unmatched']+=1;continue
  per['matched']+=1;matched_ids.add(i)
  # keep smallest qualifier-bearing entry and smallest exact-title/author record per novel qualifier signature.
  by={}
  for n,v,a,nt,new,author,ex in matches:
   if not new:continue
   if not author:continue
   if not author and len(nt)>ex+80:continue
   # Prefer table/list/card entry with author, avoid container that joins multiple citations.
   key=(tuple(sorted(new)),author)
   z=(len(nt),n,v,a,nt,new,author,ex)
   if key not in by or len(nt)<by[key][0]:by[key]=z
  if by:per['novel_refs']+=1
  for _,n,v,a,nt,new,author,ex in by.values():
   out.append([i,name,k,n.sourceline or 0,n.tag,'author_match' if author else 'title_only',r.get('title',''),r.get('author',''),b['title'],','.join(sorted(new)),v[:550],a[:250],b['reason']])
 coverage.append([file.name,len(rr),len(nodes),per['matched'],per['unmatched'],per['novel_refs']]);counts.update(per)
with open('logs/metadata/385_html_residual_coverage.tsv','w') as f:w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(['archive','hold_refs','structural_nodes','title_matched_refs','unmatched_refs','novel_qualifier_refs']);w.writerows(coverage)
with open('logs/metadata/385_html_residual_candidates.tsv','w') as f:w=csv.writer(f,delimiter='\t',lineterminator='\n');w.writerow(['id','source','csv_row','html_line','tag','match','raw_title','raw_author','current_title','novel_qualifiers','visible_entry','title_alt','prior_reason']);w.writerows([[clean(x) or '-' for x in row] for row in out])
print('all HOLD',len(q),'total source refs',sum(map(len,refs.values())),'archives',len(coverage),'archive refs',sum(x[1] for x in coverage),'unique matches',len(matched_ids),'matched counts',dict(counts),'candidates',len(out),'candidate ids',len({x[0] for x in out}))
for row in coverage:print(*row,sep=' | ')
for row in out:print(*row[:12],sep=' | ')
