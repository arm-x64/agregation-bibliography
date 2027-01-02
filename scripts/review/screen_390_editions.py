import csv,json,hashlib,sys,re
from pathlib import Path
from collections import Counter
raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()=='875e3f713118e22130ee84aee37593d8a6def802700210b4e4604a8984a50466'
data=json.loads(raw); books={b['book_id']:b for b in data['books']}
old=Path('data/review/date-edition-queue-389.csv'); assert hashlib.sha256(old.read_bytes()).hexdigest()=='0d9b6597ffc756b25e9a2ec97b4bb25e7d3db5c147407a61bf0b47f43fe70a0d'
q=list(csv.DictReader(old.open()))
prior={}
for p in [Path('logs/metadata/387_sudoc_authority.txt'),Path('logs/metadata/388_sudoc_authority.txt'),Path('logs/metadata/389_sudoc_authority.txt'),Path('logs/metadata/387_springer_authority.txt')]:
    for s in p.read_text().split('\n---\n'):
        m=re.search(r'^(\d+) \| ',s,re.M)
        if m: prior.setdefault(int(m[1]),[]).append((p.name,s))
for i in [848,853,906,1239,1306]: prior.setdefault(i,[])
rows=[]
for r in q:
    i=int(r['book_id']); b=books[i]
    if r['field']=='edition_label' and r['status']=='A_REVOIR' and b['isbn']:
        rows.append([i,b['isbn'],b['title'],b['authors'],b['publisher'],b['publication_year'],bool(i in prior)])
        if any('205 ' in s for _,s in prior.get(i,[])):
            print('PRIOR',i,b['title'],sep=' | ')
            for p,s in prior[i]: print(p,s,sep='\n')
with Path('logs/metadata/390_edition_candidates.tsv').open('w',newline='') as f: csv.writer(f,delimiter='\t',lineterminator='\n').writerows(rows)
print('cohort',len(rows),Counter(r[-1] for r in rows))
