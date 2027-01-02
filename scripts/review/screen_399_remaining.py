import csv
from pathlib import Path
seen=set()
for n in range(395,399):
    for p in (Path(f'data/review/editions-{n}.csv'), Path(f'data/review/date-edition-review-{n}.tsv')):
        if p.exists():
            with p.open() as f:
                for r in csv.DictReader(f, delimiter='\t' if p.suffix=='.tsv' else ','):
                    seen.update(int(x) for x in r['book_id'].split(';') if x.isdecimal())
for l in Path('logs/metadata/395_noisbn_candidates.txt').read_text().splitlines():
    x=l.split(' | ',1)[0]
    if x.isdecimal() and int(x)>=2500 and int(x) not in seen:
        print(l)
