import csv,json,hashlib,sys,re
from pathlib import Path
from collections import Counter
raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()=='dbc997ea28548bf30e70d1509344f4e5a96a4c21fbed91dc295366d19a53f8f0'
data=json.loads(raw); books={b['book_id']:b for b in data['books']}
old=Path('data/review/date-edition-queue-388.csv'); assert hashlib.sha256(old.read_bytes()).hexdigest()=='b64599967b75e7d34b9b187916c8426cd8c6d0e7cce766dfab4296390a9d7e1b'
q=list(csv.DictReader(old.open()))
prior={}
for p in [Path('logs/metadata/387_sudoc_authority.txt'),Path('logs/metadata/388_sudoc_authority.txt'),Path('logs/metadata/387_springer_authority.txt')]:
    for s in p.read_text().split('\n---\n'):
        m=re.search(r'^(\d+) \| ',s,re.M)
        if m: prior.setdefault(int(m[1]),[]).append((p.name,s))
rows=[]
for r in q:
    i=int(r['book_id']); b=books[i]
    if r['field']=='edition_label' and r['status']=='A_REVOIR' and b['isbn']:
        rows.append([i,b['isbn'],b['title'],b['authors'],b['publisher'],b['publication_year'],bool(i in prior)])
        if any('205 ' in s for _,s in prior.get(i,[])):
            print('PRIOR',i,b['title'],sep=' | ')
            for p,s in prior[i]: print(p,s,sep='\n')
with Path('logs/metadata/389_edition_candidates.tsv').open('w',newline='') as f: csv.writer(f,delimiter='\t',lineterminator='\n').writerows(rows)
print('cohort',len(rows),Counter(r[-1] for r in rows))
