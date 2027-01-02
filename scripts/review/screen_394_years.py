import csv
from pathlib import Path
from collections import Counter
queue={(r['book_id'], r['field']):r for r in csv.DictReader(open('data/review/date-edition-queue-393.csv'))}
src=Path('logs/metadata/393_single_year_hold_candidates.txt').read_text().splitlines()
c=Counter()
out=[]
for line in src:
    i,y,*_=line.split(' | ')
    i=i.strip(); q=queue[i,'publication_year']
    decision='ACTIVE' if q['status']=='A_REVOIR' else q['status']
    if decision=='ACTIVE' and not 1850<=int(y)<=2026: decision='ID_OR_OTHER_TOKEN'
    c[decision]+=1
    out.append(decision+' | '+line)
Path('logs/metadata/394_lexical_screen.txt').write_text('\n'.join(out)+'\n')
print(len(out), c)
