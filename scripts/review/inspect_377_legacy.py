import csv,re,collections
from pathlib import Path
p=Path('../bib-376/data/review/isbn-queue-376.csv')
h=[r for r in csv.DictReader(p.open()) if r['status']=='HOLD_CONCRET']
print('HOLD',len(h))
pat=re.compile(r'koha|bibliopac|biblionumber|catalogue.*(?:ancien|inaccessible|indisponib|non r[eé]solu)|(?:notice|lien|source).*(?:403|404|410|inaccessible|indisponible|non r[eé]solu)',re.I)
out=[]
for r in h:
 if pat.search(r['reason']+' '+r['evidence']):
  out.append(r)
print('Legacy or access-limited mentions',len(out),collections.Counter(r['priority'] for r in out))
for r in out:print(' | '.join(r[x] for x in ('book_id','title','authors','publisher','reason','evidence','original_citations')))
