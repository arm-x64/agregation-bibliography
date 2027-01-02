import csv,json,re,sys,hashlib
from pathlib import Path
from collections import Counter
p=Path(sys.argv[1]); raw=p.read_bytes()
assert hashlib.sha256(raw).hexdigest()=='4a2400870dc91e40fe57981e71bb58a5eddb72cebdb1f18855169332def5c672'
data=json.loads(raw); books={b['book_id']:b for b in data['books']}
old=Path('data/review/date-edition-queue-386.csv')
assert hashlib.sha256(old.read_bytes()).hexdigest()=='4f338a9ff7048cbcf348e033927eb0ba9d85f5483a6a7c8dea99b358338bb383'
q=list(csv.DictReader(old.open()))
fields={}
for r in q:
    i=int(r['book_id'])
    if r['status']=='A_REVOIR' and books[i]['isbn'] and not r['evidence']:
        fields.setdefault(i,set()).add(r['field'])
print('eligible',len(fields),Counter(f for fs in fields.values() for f in fs))
for p in sorted(Path('data/review/metadata').glob('[0-9][0-9][0-9]_*.md')):
    for no,line in enumerate(p.read_text().splitlines(),1):
        m=re.match(r'^\|\s*(\d+)\s*\|',line)
        if not m: continue
        i=int(m[1])
        if i not in fields: continue
        if not re.search(r'(?i)edition|édition|\b(?:19|20)\d\d\b',line): continue
        print(i,','.join(sorted(fields[i])),books[i]['isbn'],books[i]['publication_year'],books[i]['edition_label'],p.name,no,line,sep=' | ')
