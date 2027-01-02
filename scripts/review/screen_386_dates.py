import csv,json,sys
from pathlib import Path
from collections import Counter
data=json.loads(Path(sys.argv[1]).read_text())
books={b['book_id']:b for b in data['books']}
candidates={i:b for i,b in books.items() if b['isbn'] and (b['publication_year'] is None or b['edition_label'] is None)}
print('candidate count',len(candidates),Counter((b['publication_year'] is None,b['edition_label'] is None) for b in candidates.values()))
rows={}
for p in sorted(Path('data/review').glob('editions-*.csv')):
    if p.stem.split('-')[-1].isdigit() and int(p.stem.split('-')[-1])>=338:
        for r in csv.DictReader(p.open()):
            i=int(r['book_id'])
            if i in candidates and r.get('proposed_isbn')==candidates[i]['isbn'] and r.get('isbn')!=r.get('proposed_isbn'):
                b=candidates[i]; rows[i]=(p.name,b['publication_year'],b['edition_label'],b['title'],r['evidence'])
for i,r in sorted(rows.items()): print(i,*r,sep=' | ')
