import csv,json,hashlib,sys
from pathlib import Path
from collections import Counter
raw=Path(sys.argv[1]).read_bytes(); assert hashlib.sha256(raw).hexdigest()=='fd3c04d597287a729e74b9b8e95fffecd2fa1b6561a499c57ac8a855e4271fa7'
d=json.loads(raw); books={b['book_id']:b for b in d['books']}
old=Path('data/review/date-edition-queue-387.csv'); assert hashlib.sha256(old.read_bytes()).hexdigest()=='18af963a145116191d51ce21cef3b08fd8149726e3ae68586d9b6afe8fa64e13'
q=list(csv.DictReader(old.open()))
history={}
for p in sorted(Path('data/review').glob('editions-*.csv')):
    if p.stem.split('-')[-1].isdigit() and 338<=int(p.stem.split('-')[-1])<=384:
        for r in csv.DictReader(p.open()):
            i=int(r['book_id'])
            if r.get('proposed_isbn')==books[i]['isbn'] and r.get('isbn')!=r.get('proposed_isbn'): history[i]=(p.name,r['evidence'])
rows=[]
for r in q:
    i=int(r['book_id']); b=books[i]
    if r['field']=='publication_year' and r['status']=='A_REVOIR' and b['isbn']:
        p,ev=history.get(i,('',''))
        rows.append([i,b['isbn'],b['title'],b['authors'],b['publisher'],b['edition_label'],p,ev])
with Path('logs/metadata/388_known_years.tsv').open('w',newline='') as f: csv.writer(f,delimiter='\t',lineterminator='\n').writerows(rows)
print(len(rows),Counter(bool(r[6]) for r in rows))
