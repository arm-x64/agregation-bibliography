import csv,collections,re
from pathlib import Path
p=Path('../bib-376/data/review/isbn-queue-376.csv')
h=[r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET' and 'Naereen' in r['original_citations']]
print('Original Naereen references remaining',len(h),collections.Counter(r['priority'] for r in h))
for r in h:print(' | '.join(r[x] for x in ('book_id','title','authors','publisher','reason','evidence','original_citations')))
