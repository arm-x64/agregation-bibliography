#!/usr/bin/env python3
"""Join six original keyed bibliographies to current HOLD ledger, never use fuzzy evidence as an assignment."""
import collections,csv,re,hashlib
from pathlib import Path
q={int(r['book_id']):r for r in csv.DictReader(open('data/review/isbn-queue-379.csv')) if r['status']=='HOLD_CONCRET'}
rows=list(csv.DictReader(open('logs/metadata/380_key_csv.tsv'),delimiter='\t'))
hits=list(csv.DictReader(open('logs/metadata/380_key_pdf.tsv'),delimiter='\t'))
key_sources={r['source'] for r in hits}; cohort=[r for r in rows if r['source'] in key_sources]
by_src=collections.defaultdict(list)
for r in cohort:by_src[r['source']].append(r)
with open('logs/metadata/380_key_cohort.tsv','w') as f:
 w=csv.writer(f,delimiter='\t');w.writerow(['book_id','source','row','raw_fields','current_title','existing_year','existing_edition','prior_reason','prior_evidence','pending'])
 for r in cohort:
  z=q[int(r['book_id'])];w.writerow([r['book_id'],r['source'],r['row'],r['raw_fields'],z['title'],z['publication_year'],z['edition_label'],z['reason'],z['evidence'],'ADD 9782311014006' if int(r['book_id'])==188 else 'No new safe ISBN'])
print('cohort refs',len(cohort),'unique IDs',len({r['book_id'] for r in cohort}),'nonkey-source refs',len(rows)-len(cohort),'unique IDs with no keyed cohort',len(set(q)-{int(r['book_id']) for r in cohort}))
for src,rr in sorted(by_src.items()):print(src,'refs',len(rr),'IDs',len({r['book_id'] for r in rr}),'keyed lines',sum(h['source']==src for h in hits))
print('Naereen exact raw keys (not standardized bibliographic codes)',len([r for r in cohort if r['field_names']=='reference_key']))
