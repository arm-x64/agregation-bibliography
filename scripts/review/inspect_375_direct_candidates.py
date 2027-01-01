import csv,json,sys
from pathlib import Path
p=Path(sys.argv[1])
c=json.loads(Path(sys.argv[2]).read_text())
queue={int(r['book_id']):r for r in csv.DictReader(p.open())}
books={b['book_id']:b for b in c['books']}
for n in map(int,sys.argv[3:]):
    r=queue[n]
    print(n, books[n], '\nreason:',r['reason'],'\nevidence:',r['evidence'],'\nsource:',r['original_citations'])
