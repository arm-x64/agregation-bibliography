#!/usr/bin/env python3
"""Compare A6 and B6 language heuristic coverage, identify residual titles."""
import csv,re,json
from pathlib import Path
known={int(r['book_id']) for r in csv.DictReader(Path('logs/metadata/375_candidate_occurrences.tsv').open(),delimiter='\t')}
h={int(r['book_id']):r for r in csv.DictReader(Path('data/review/isbn-queue-375.csv').open()) if r['status']=='HOLD_CONCRET' and int(r['book_id']) not in known}
a={int(r['book_id']) for r in csv.DictReader(Path('logs/metadata/376_fr_screen.tsv').open(),delimiter='\t')}
b={int(m.group(1)) for m in re.finditer(r'^(\d+) \| ',Path('../bib-376-root-audit/logs/metadata/376_foreign_screen.txt').read_text(),re.M)}
remaining=set(h)-a-b
print('cohort',len(h),'A6',len(a),'B6',len(b),'overlap',len(a&b),'unclassified',len(remaining))
for i in sorted(remaining):
 r=h[i];print(' | '.join(r[x] for x in ('book_id','title','authors','publisher','reason','evidence')))
