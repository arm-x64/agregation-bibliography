#!/usr/bin/env python3
import csv,json,re,hashlib,collections,subprocess
from pathlib import Path
raw=Path('../catalogue382-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='c54b55a9a83257106a8cd413bb4e716a84eff01d9bed9bd3e6f13a88620d3c70'
qp=Path('data/review/isbn-queue-382.csv');assert hashlib.sha256(qp.read_bytes()).hexdigest()=='f4ca5723105651225ea43e28c7720c2952d6043dac1dadf10dc500576d805229'
p=json.loads(raw);books={b['book_id']:b for b in p['books']};q={int(r['book_id']):r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'};assert len(q)==1527
# Actual dated content, conservative latest documented date rather than course year or dynamic capture.
fixed={
 'antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_devs.csv':(2024,'printed latest update 21 Nov 2024'),
 'antoinebarrier.pages-perso.free.fr__fr__documents__agregation__agreg_lecons.csv':(2021,'printed latest update 2 June 2021'),
 'benjamin.dadoun.free.fr__couplages.csv':(2014,'fixed original PDF creation date 8 Nov 2014 only; metadata not conclusive alone'),
 'coindesmaths.fr__files__agreg__livre.csv':(2022,'fixed guide 2021, original PDF creation/mod 29 Jun 2022'),
 'github.com__Naereen__Bibliographie-agregation-maths-option-info__blob__main__references.csv':(2021,'printed 8 March 2021'),
 'imo.universite-paris-saclay.fr__damien.thomine__fr__archives__Enseignement2223__AgregationInterne__InformationsRentree.csv':(2022,'session 2022-23; fixed PDF creation 15 Jun 2022'),
 'jill-jenn.net___static__dog.csv':(2014,'printed 25 Oct 2014'),
 'megamathsblog.blogspot.com__2018__05__ils-ont-reussi-lagregation-interne-2018.csv':(2018,'dated article 2 May 2018; apply only original narrative, not dynamic links'),
 'perso.ens-rennes.fr__pierre.le-barbenchon__ref.csv':(2020,'printed session 2018/19, fixed PDF creation 21 Jul 2020'),
 'webusers.imj-prg.fr__jimmy.lamboley__fichiers__Poly-Agreg.csv':(2023,'printed version 5 Feb 2023'),
 'web.archive.org__web__20221024215927__https__minerve.bretagne.ens-cachan.fr__images__Biblioagreg.csv':(2019,'printed title year 2019, original PDF creation 5 Aug 2019'),
}
def ean(s):
 s=re.sub('[^0-9X]','',s.upper())
 if len(s)==10:
  if sum((10-i)*(10 if c=='X' else int(c)) for i,c in enumerate(s))%11:return None
  s='978'+s[:9];s+=str((-sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(s)))%10)
 if len(s)==13 and s.isdigit() and s.startswith(('978','979')) and sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(s))%10==0:return s
 return None
used={x:i for i,b in books.items() if b['isbn'] and (x:=ean(b['isbn']))};groups=collections.defaultdict(list);allrefs=collections.Counter();sourcecounts=collections.Counter()
for s in p['sources']:
 i=s['book_id'];fname=s['source_filename'];
 if i not in q:continue
 allrefs[fname]+=1
 if fname in fixed:groups[i].append((fname,s['row'],fixed[fname][0]));sourcecounts[fname]+=1
rawrows={};out=[];counts=collections.Counter()
for i,r in sorted(q.items()):
 if i not in groups:counts['outside_fixed_bibliography']+=1;continue
 g=groups[i];earliest=min(x[2] for x in g)
 isbn=sorted({x for m in re.findall(r'(?<![\dA-Z])(?:97[89]\d{10}|\d{9}[\dX])(?![\dA-Z])',r['reason']+' '+r['evidence'].split(' ; ')[0]) if (x:=ean(m))});free=[s for s in isbn if s not in used];occ=[f'{s}:{used[s]}' for s in isbn if s in used];years=sorted({int(x) for x in re.findall(r'\b(?:18|19|20)\d{2}\b',r['reason'])});before=[x for x in years if x<=earliest];after=[x for x in years if x>earliest]
 if not free and occ:cat='only_occupied_candidate'
 elif before and after:cat='date_straddle'
 elif after and not before:cat='only_later_digits'
 elif free:cat='free_candidate_no_date_straddle'
 else:cat='no_date_discriminator'
 counts[cat]+=1;orig=[]
 for name,n,year in g:
  if name not in rawrows:
   rp=Path('data/csv_repaired')/name; pth=rp if rp.exists() else Path('data/csv')/name;rawrows[name]=list(csv.DictReader(pth.open(errors='replace')))
  orig.append(f'{name}:{n} ({year}; {fixed[name][1]})='+str(rawrows[name][int(n)-1]))
 out.append([i,cat,earliest,r['title'],r['authors'],r['publisher'],r['publication_year'],r['edition_label'],';'.join(map(str,before)),';'.join(map(str,after)),';'.join(free),';'.join(occ),r['reason'],r['evidence'],'; '.join(orig),r['duplicate_candidates']])
with open('logs/metadata/383_bibliography_cutoffs.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','category','earliest_fixed_cutoff','title','authors','publisher','year','edition','prior_digits_at_or_before','prior_digits_after','free_ISBN','occupied_ISBN','reason','evidence','original_raw','duplicates']);w.writerows(out)
with open('logs/metadata/383_bibliography_sources.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['source','all_HOLD_refs','selected_cutoff','date_evidence']);w.writerows([name,n,*fixed.get(name,('','No verified fixed authored date or outside scope'))] for name,n in sorted(allrefs.items()))
print('all HOLD',len(q),'source refs',sum(allrefs.values()),'fixed authored ids',len(groups),'refs',sum(sourcecounts.values()),'counts',dict(counts),'source counts',dict(sourcecounts))
for x in out:
 if x[1] in {'date_straddle','only_later_digits','free_candidate_no_date_straddle'}:print('|'.join(map(str,x[:13])))
