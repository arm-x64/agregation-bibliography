"""Generate exact reviewed year/edition changes and preserve existing field ledger."""
import csv,hashlib,json,re,sys
from pathlib import Path
from collections import Counter
SHA='7fa3b1bf1fa990c83605357d686bcdeb5f64f0932243bcb3b8752642478db5b9'
FIELDS=['book_id','title','subtitle','authors','publisher','publication_year','edition_label','volume','isbn','subject','proposed_isbn','proposed_publication_year','proposed_edition_label','evidence']
raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()==SHA
d=json.loads(raw); books={b['book_id']:b for b in d['books']}
assert len(books)==2320 and len(d['sources'])==3221
assert [sum(b[k] is not None for b in books.values()) for k in ('isbn','publication_year','edition_label')]==[796,1255,512]
old=Path('data/review/date-edition-queue-408.csv')
assert hashlib.sha256(old.read_bytes()).hexdigest()=='910bcaaeaf59e4688fca073d800f77e95f063b373f8e83afe9d42435787b59df'
queue=list(csv.DictReader(old.open()))
bykey={(int(r['book_id']),r['field']):r for r in queue}; assert len(bykey)==len(queue)==3288
decisions=list(csv.DictReader(Path('data/review/date-edition-decisions-409.csv').open()))
changes={}
for r in decisions:
    i=int(r['book_id']); field=r['field']; b=books[i]; q=bykey[i,field]
    assert b[field] is None and q['status']=='A_REVOIR'
    if q['status']=='HOLD_DATE':
        r['reason'] += ' Prior hold retained: '+q['reason']+' ; '+q['evidence']
    assert r['status'] in {'AJOUT_409','HOLD_DATE','HOLD_EDITION'}
    q.update(status=r['status'],value=r['value'],evidence=r['evidence'],reason=r['reason'])
    if r['status']=='AJOUT_409':
        val=int(r['value']) if field=='publication_year' else r['value']
        assert val
        changes.setdefault(i,{})[field]=(val,r['evidence'],r['reason'])
rows=[]
for i,c in sorted(changes.items()):
    b=books[i]
    ev=' ; '.join(f'{f} : {e} ; {why}' for f,(v,e,why) in c.items())
    cites='; '.join(f"{r['source_filename']}:{r['row']}" for r in d['sources'] if r['book_id']==i)
    rows.append(dict({k:b[k] for k in FIELDS[:10]},proposed_isbn=b['isbn'],proposed_publication_year=c.get('publication_year',(b['publication_year'],))[0],proposed_edition_label=c.get('edition_label',(b['edition_label'],))[0],evidence=f'Citations préservées : {cites} ; {ev}'))
def write(p,fields,rows):
    with Path(p).open('w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=fields,lineterminator='\n'); w.writeheader(); w.writerows(rows)
write('data/review/editions-409.csv',FIELDS,rows)
write('data/review/date-edition-queue-409.csv',queue[0].keys(),queue)
canonical=hashlib.sha256('\n'.join('\t'.join('' if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()).hexdigest()
print(len(rows),canonical,Counter(f for fs in changes.values() for f in fs),Counter(r['status'] for r in queue))
