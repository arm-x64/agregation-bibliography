import csv,json,hashlib,sys,re
from pathlib import Path
from collections import Counter
raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()=='a840591faa62190f3e1e040441a8e5b891c5419a583d9d1482d036ed556cdf91'
data=json.loads(raw); books={b['book_id']:b for b in data['books']}
old=Path('data/review/date-edition-queue-392.csv'); assert hashlib.sha256(old.read_bytes()).hexdigest()=='8a95110a996aac3f35491acde9e26c62b67f9c36b2f96a6c49685371c9d38c72'
q=list(csv.DictReader(old.open()))
prior={}
for p in [Path('logs/metadata/387_sudoc_authority.txt'),Path('logs/metadata/388_sudoc_authority.txt'),Path('logs/metadata/389_sudoc_authority.txt'),Path('logs/metadata/387_springer_authority.txt'),Path('logs/metadata/390_sudoc_authority.txt'),Path('logs/metadata/391_sudoc_authority.txt'),Path('logs/metadata/392_sudoc_authority.txt')]:
    for s in p.read_text().split('\n---\n'):
        m=re.search(r'^(\d+) \| ',s,re.M)
        if m: prior.setdefault(int(m[1]),[]).append((p.name,s))
for i in [848,853,906,1239,1306,359,857,1603,1970,2719,762]: prior.setdefault(i,[])
rows=[]
for r in q:
    i=int(r['book_id']); b=books[i]
    if r['field']=='publication_year' and r['status']=='A_REVOIR' and b['isbn']:
        rows.append([i,b['isbn'],b['title'],b['authors'],b['publisher'],b['publication_year'],bool(i in prior)])
        if i in prior:
            print('PRIOR',i,b['title'],sep=' | ')
            for p,s in prior[i]: print(p,s,sep='\n')
with Path('logs/metadata/393_year_candidates.tsv').open('w',newline='') as f: csv.writer(f,delimiter='\t',lineterminator='\n').writerows(rows)
print('cohort',len(rows),Counter(r[-1] for r in rows))
