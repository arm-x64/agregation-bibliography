#!/usr/bin/env python3
import csv,json,re,hashlib,collections
from pathlib import Path
raw=Path('../catalogue381-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='5f340df49783653cffe4887862e80f331c1a9df212431613a2dc53dc3269233b'
qp=Path('data/review/isbn-queue-381.csv');assert hashlib.sha256(qp.read_bytes()).hexdigest()=='a7cd65ec459f17aa653ea0ffcf9a1cf24f6e3a65476be53b9a51328ef9421fd6'
p=json.loads(raw);books={b['book_id']:b for b in p['books']}; q={int(r['book_id']):r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1528

def clean(s):return re.sub('[^0-9X]','',s.upper())
def ean(s):
 s=clean(s)
 if len(s)==10:
  if sum((10-i)*(10 if c=='X' else int(c)) for i,c in enumerate(s))%11:return None
  s='978'+s[:9];s+=str((-sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(s)))%10)
 if len(s)==13 and s.isdigit() and s.startswith(('978','979')) and sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(s))%10==0:return s
 return None
used={ean(b['isbn']):i for i,b in books.items() if b['isbn'] and ean(b['isbn'])};groups=collections.defaultdict(list); ref=[]
for s in p['sources']:
 i=s['book_id'];fname=s['source_filename'];
 if i not in q:continue
 if 'bibli.htm--' in fname:label='Rennes2007';cutoff=2007
 elif 'malle-lyon' in fname:label='Lyon2010';cutoff=2010
 elif fname=='agreg.org__data__uploads__rapports__rapport_2026.csv':label='Jury2026';cutoff=2026
 elif fname.startswith('irems.u-paris'):label='IREMS_no_explicit_collection_date';cutoff=None
 elif fname.startswith('cyu.libguides'):label='CY_mixed';cutoff=None
 else:continue
 ref.append((i,label,cutoff,fname,s['row']));groups[i].append((label,cutoff,fname,s['row']))
rawrows={};out=[];counts=collections.Counter();labels=collections.Counter()
for i,r in sorted(q.items()):
 if i not in groups:counts['outside_physical_source_cohort']+=1;continue
 g=groups[i];cats=sorted({x[0] for x in g});labels.update(cats);dates=[x[1] for x in g if x[1]];earliest=min(dates) if dates else None
 isbn=sorted({x for m in re.findall(r'(?<![\dA-Z])(?:97[89]\d{10}|\d{9}[\dX])(?![\dA-Z])',r['reason']+' '+r['evidence'].split(' ; ')[0]) if (x:=ean(m))});free=[s for s in isbn if s not in used];occ=[f'{s}:{used[s]}' for s in isbn if s in used];years=sorted({int(x) for x in re.findall(r'\b(?:18|19|20)\d{2}\b',r['reason'])});before=[x for x in years if earliest and x<=earliest];after=[x for x in years if earliest and x>earliest]
 if not earliest:cat='physical_or_mixed_no_verified_cutoff'
 elif earliest==2026:cat='current_jury_no_historical_cutoff'
 elif not free and occ:cat='historical_only_occupied_candidate'
 elif before and after:cat='historical_date_straddle'
 elif after and not before:cat='historical_only_later_dates'
 elif free:cat='historical_free_candidate_no_date_straddle'
 else:cat='historical_remaining_no_cutoff_discriminator'
 counts[cat]+=1;orig=[]
 for _,_,name,n in g:
  if name not in rawrows:
   rp=Path('data/csv_repaired')/name; pth=rp if rp.exists() else Path('data/csv')/name
   rawrows[name]=list(csv.DictReader(pth.open(errors='replace')))
  orig.append(f'{name}:{n}='+str(rawrows[name][int(n)-1]))
 out.append([i,cat,';'.join(cats),earliest,r['title'],r['authors'],r['publisher'],r['publication_year'],r['edition_label'],';'.join(map(str,before)),';'.join(map(str,after)),';'.join(free),';'.join(occ),r['reason'],r['evidence'],'; '.join(orig),r['duplicate_candidates']])
with open('logs/metadata/382_physical_cutoffs.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','category','source_groups','earliest_verified_cutoff','title','authors','publisher','year','edition','prior_years_at_or_before','prior_years_after','free_ISBN','occupied_ISBN','reason','evidence','original_raw','duplicates']);w.writerows(out)
print('all HOLD',len(q),'physical-linked ids',len(groups),'refs',len(ref),'counts',dict(counts),'labels',dict(labels))
for x in out:
 if x[1] in {'historical_date_straddle','historical_only_later_dates','historical_free_candidate_no_date_straddle'}:print('|'.join(map(str,x[:14])))
