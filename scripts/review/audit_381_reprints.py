#!/usr/bin/env python3
import csv,json,re,hashlib,collections
from pathlib import Path
raw=Path('../catalogue380-root.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='89cd8680bd4fd3e6d5b00ed639446af9db9297e79a3b5c98881785d88ee096a9'
qp=Path('data/review/isbn-queue-380.csv');assert hashlib.sha256(qp.read_bytes()).hexdigest()=='3130efaf0ae64721d56105873c30a9999f3bcfbc2018670c70267ebf3f690b64'
books={b['book_id']:b for b in json.loads(raw)['books']}; q=[r for r in csv.DictReader(qp.open()) if r['status']=='HOLD_CONCRET'];assert len(q)==1529
used={re.sub('[^0-9X]','',b['isbn'].upper())[0:12] if len(re.sub('[^0-9X]','',b['isbn'].upper()))==13 else '978'+re.sub('[^0-9X]','',b['isbn'].upper())[:9]:i for i,b in books.items() if b['isbn']}
def valid(s):
 return len(s)==13 and sum(int(c)*(1 if i%2==0 else 3) for i,c in enumerate(s))%10==0
categories=collections.Counter();out=[]
for r in q:
 reason=r['reason'];isbn=sorted(set(x for x in re.findall(r'(?<!\d)97[89]\d{10}(?!\d)',reason+' '+r['evidence']) if valid(x)));free=[s for s in isbn if s[:12] not in used];occ=[f'{s}:{used[s[:12]]}' for s in isbn if s[:12] in used]
 date=r['publication_year']; years=sorted(set(re.findall(r'\b(?:18|19|20)\d{2}\b',reason)))
 m=bool(re.search(r'tirage|réimpr|reprint|réédit|date|année|publication|DL|copyright|imprint|éditeur|imprimé.*édition',reason,re.I)); conflict=bool(re.search(r'contradic|mismatch|incertain|différ|versus|\bvs\b|pas.*exact|non.*établi|non.*discrimin|distinct',reason,re.I))
 if not date: cat='undated'
 elif not m and len(years)<2:cat='dated_no_reprint_signal'
 elif re.search(r'(?:field|champ|zone)[ -]?305\b|autres tirages',reason+' '+r['evidence'],re.I):cat='explicit_305_already'
 elif occ and not free:cat='occupied'
 elif not free:cat='dated_no_valid_candidate'
 elif r['duplicate_candidates']:cat='dated_candidate_duplicate'
 elif conflict or len(years)>1:cat='candidate_date_conflict'
 else:cat='dated_other_candidate'
 categories[cat]+=1;out.append([r['book_id'],cat,date,r['edition_label'],r['title'],r['authors'],r['publisher'],';'.join(years),';'.join(free),';'.join(occ),reason,r['evidence'],r['original_citations'],r['duplicate_candidates']])
with open('logs/metadata/381_reprint_screen.tsv','w') as f:w=csv.writer(f,delimiter='\t');w.writerow(['id','category','year','edition','title','authors','publisher','reason_years','free_isbn','occupied_isbn','reason','evidence','original','duplicates']);w.writerows(out)
print(categories)
for r in out:
 if r[1] in {'candidate_date_conflict','dated_other_candidate','dated_candidate_duplicate'}: print('|'.join(map(str,r[:11])))
