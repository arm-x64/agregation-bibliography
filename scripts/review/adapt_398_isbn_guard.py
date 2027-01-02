from pathlib import Path
p=Path('scripts/review/build_metadata_398.py'); s=p.read_text()
s=s.replace('rows=[]','''# New independently confirmed IEC print, not any SMF manifestation.
new_id=2899; new_isbn='9782903594121'; a=books[new_id]
assert a['isbn'] is None and a['publisher']=='Institut Elie Cartan' and a['publication_year'] is None
assert sum(int(x)*(1 if j%2==0 else 3) for j,x in enumerate(new_isbn))%10==0
stem=lambda x: ('978'+x[:9]) if len(x)==10 else x[:12] if len(x)==13 else None
norm=lambda x: re.sub(r'[^0-9X]','',x.upper())
assert not any(stem(norm(b['isbn']))==new_isbn[:12] for b in books.values() if b['isbn'])
assert changes[new_id]['publication_year'][0]==1990
for k in ('publication_year','edition_label'):
    r=bykey[new_id,k]; assert r['isbn']=='' and r['prior_isbn_status']=='HOLD_CONCRET'
    r['isbn']=new_isbn
rows=[]''')
s=s.replace("proposed_isbn=b['isbn']","proposed_isbn=new_isbn if i==new_id else b['isbn']")
s=s.replace("write('data/review/date-edition-queue-398.csv',queue[0].keys(),queue)",'''write('data/review/date-edition-queue-398.csv',queue[0].keys(),queue)
# Preserve all historic ISBN ledger fields; update only the newly resolved record.
p=Path('data/review/isbn-queue-384.csv'); assert hashlib.sha256(p.read_bytes()).hexdigest()=='8a1f0ee9da89a6daccb31983769d95dd44e535ab50668a9638aea1f8773f3f8c'
IQ=list(csv.DictReader(p.open())); rows_i=[r for r in IQ if int(r['book_id'])==new_id]; assert len(rows_i)==1
r=rows_i[0]; assert r['status']=='HOLD_CONCRET' and r['identified_isbn']==''
r['prior_status']=r['status'];r['prior_reason']=r['reason']+' ; historical prior reason: '+r['prior_reason'];r['prior_evidence']=r['evidence']+' ; historical prior evidence: '+r['prior_evidence']
r['status']='AJOUT_398';r['identified_isbn']=new_isbn;r['publication_year']='1990';r['last_review_checkpoint']='398';r['last_review_date']='2027-01-02';r['reason']=changes[new_id]['publication_year'][2];r['evidence']=changes[new_id]['publication_year'][1]
write('data/review/isbn-queue-398.csv',IQ[0].keys(),IQ)''')
# inspect actual header (legacy status fields are isbn_hold_status / isbn_hold_reason)
header=Path('data/review/date-edition-queue-397.csv').open().readline()
if 'prior_isbn_status' not in header:
    import csv
    f=next(csv.reader([header]))
    sts=next(k for k in f if 'isbn' in k and 'status' in k)
    s=s.replace('prior_isbn_status',sts)
p.write_text(s)
p=Path('scripts/review/build_398_sql_tests.py');s=p.read_text()
s=s.replace("n=len(rows); years=","isbn_new=[r for r in rows if not r['isbn'] and r['proposed_isbn']]; assert len(isbn_new)==1 and isbn_new[0]['book_id']=='2899' and isbn_new[0]['proposed_isbn']=='9782903594121'\nn=len(rows); years=")
s=s.replace(".replace('isbn IS NULL AND proposed_isbn IS NOT NULL) <> 1','isbn IS DISTINCT FROM proposed_isbn) <> 0')",'')
s=s.replace("inc=inc.replace('SET isbn=c.new_isbn, publication_year=c.new_year, edition_label=c.new_edition','SET publication_year=c.new_year, edition_label=c.new_edition')","# Mixed-field checkpoint preserves old ISBNs and updates only one reviewed ISBN.")
s=s.replace(".replace('publication_year IS NULL) <> 1328'",".replace('isbn IS NULL) <> 1525','isbn IS NULL) <> 1524').replace('publication_year IS NULL) <> 1328'")
s=s.replace(" - CASE WHEN m.publication_year", " - CASE WHEN m.isbn IS DISTINCT FROM m.proposed_isbn THEN ARRAY['isbn'] ELSE ARRAY[]::text[] END\n - CASE WHEN m.publication_year",1)
s=s.replace(".replace(\"SET isbn='3540314210' WHERE book_id=3\",\"SET isbn='test-conflict' WHERE book_id=\"+fixture)",".replace(\"SET isbn='3540314210' WHERE book_id=3\",\"SET isbn='2903594120' WHERE book_id=3\")")
s=s.replace("Mutated original ISBN (including NULL); batch must fail guarded predicate.","ISBN-10 equivalent of newly assigned 9782903594121 (normalized stem).")
s=s.replace(".replace(\"reject collision '398 metadata: ISBN collision'\",\"reject collision '398 metadata: unexpected old values'\")",'')
s=s.replace("zero ISBN changes')","one ISBN addition')")
p.write_text(s)
