"""Generate exact reviewed year/edition changes and preserve existing field ledger."""
import csv,hashlib,json,re,sys
from pathlib import Path
from collections import Counter
SHA='b035821689b247cf61d599634222942221668dd3885a8b7e11585e12f2dd9c87'
FIELDS=['book_id','title','subtitle','authors','publisher','publication_year','edition_label','volume','isbn','subject','proposed_isbn','proposed_publication_year','proposed_edition_label','evidence']
raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()==SHA
d=json.loads(raw); books={b['book_id']:b for b in d['books']}
assert len(books)==2320 and len(d['sources'])==3221
assert [sum(b[k] is not None for b in books.values()) for k in ('isbn','publication_year','edition_label')]==[795,1226,444]
old=Path('data/review/date-edition-queue-397.csv')
assert hashlib.sha256(old.read_bytes()).hexdigest()=='658676d883ed07a821f7cf7a9a043110e462aceb77d4ed7c08e5fcb3f31b5035'
queue=list(csv.DictReader(old.open()))
bykey={(int(r['book_id']),r['field']):r for r in queue}; assert len(bykey)==len(queue)==3288
decisions=list(csv.DictReader(Path('data/review/date-edition-decisions-398.csv').open()))
changes={}
for r in decisions:
    i=int(r['book_id']); field=r['field']; b=books[i]; q=bykey[i,field]
    assert b[field] is None and q['status']=='A_REVOIR'
    if q['status']=='HOLD_DATE':
        r['reason'] += ' Prior hold retained: '+q['reason']+' ; '+q['evidence']
    assert r['status'] in {'AJOUT_398','HOLD_DATE','HOLD_EDITION'}
    q.update(status=r['status'],value=r['value'],evidence=r['evidence'],reason=r['reason'])
    if r['status']=='AJOUT_398':
        val=int(r['value']) if field=='publication_year' else r['value']
        assert val
        changes.setdefault(i,{})[field]=(val,r['evidence'],r['reason'])
# New independently confirmed IEC print, not any SMF manifestation.
new_id=2899; new_isbn='9782903594121'; a=books[new_id]
assert a['isbn'] is None and a['publisher']=='Institut Elie Cartan' and a['publication_year'] is None
assert sum(int(x)*(1 if j%2==0 else 3) for j,x in enumerate(new_isbn))%10==0
stem=lambda x: ('978'+x[:9]) if len(x)==10 else x[:12] if len(x)==13 else None
norm=lambda x: re.sub(r'[^0-9X]','',x.upper())
assert not any(stem(norm(b['isbn']))==new_isbn[:12] for b in books.values() if b['isbn'])
assert changes[new_id]['publication_year'][0]==1990
for k in ('publication_year','edition_label'):
    r=bykey[new_id,k]; assert r['isbn']=='' and r['isbn_hold_status']=='HOLD_CONCRET'
    r['isbn']=new_isbn
rows=[]
for i,c in sorted(changes.items()):
    b=books[i]
    ev=' ; '.join(f'{f} : {e} ; {why}' for f,(v,e,why) in c.items())
    cites='; '.join(f"{r['source_filename']}:{r['row']}" for r in d['sources'] if r['book_id']==i)
    rows.append(dict({k:b[k] for k in FIELDS[:10]},proposed_isbn=new_isbn if i==new_id else b['isbn'],proposed_publication_year=c.get('publication_year',(b['publication_year'],))[0],proposed_edition_label=c.get('edition_label',(b['edition_label'],))[0],evidence=f'Citations préservées : {cites} ; {ev}'))
def write(p,fields,rows):
    with Path(p).open('w',newline='',encoding='utf-8') as f:
        w=csv.DictWriter(f,fieldnames=fields,lineterminator='\n'); w.writeheader(); w.writerows(rows)
write('data/review/editions-398.csv',FIELDS,rows)
write('data/review/date-edition-queue-398.csv',queue[0].keys(),queue)
# Preserve all historic ISBN ledger fields; update only the newly resolved record.
p=Path('data/review/isbn-queue-384.csv'); assert hashlib.sha256(p.read_bytes()).hexdigest()=='8a1f0ee9da89a6daccb31983769d95dd44e535ab50668a9638aea1f8773f3f8c'
IQ=list(csv.DictReader(p.open())); rows_i=[r for r in IQ if int(r['book_id'])==new_id]; assert len(rows_i)==1
r=rows_i[0]; assert r['status']=='HOLD_CONCRET' and r['identified_isbn']==''
r['prior_status']=r['status'];r['prior_reason']=r['reason']+' ; historical prior reason: '+r['prior_reason'];r['prior_evidence']=r['evidence']+' ; historical prior evidence: '+r['prior_evidence']
r['status']='AJOUT_398';r['identified_isbn']=new_isbn;r['publication_year']='1990';r['last_review_checkpoint']='398';r['last_review_date']='2027-01-02';r['reason']=changes[new_id]['publication_year'][2];r['evidence']=changes[new_id]['publication_year'][1]
write('data/review/isbn-queue-398.csv',IQ[0].keys(),IQ)
canonical=hashlib.sha256('\n'.join('\t'.join('' if r[k] is None else str(r[k]) for k in FIELDS) for r in rows).encode()).hexdigest()
print(len(rows),canonical,Counter(f for fs in changes.values() for f in fs),Counter(r['status'] for r in queue))
