#!/usr/bin/env python3
"""Read remaining source title volume/subtitle discriminators and identify older CSV field shifts."""
import csv,collections
from pathlib import Path
p=Path('logs/metadata/378_discriminator_screen.tsv')
rows=list(csv.DictReader(p.open(),delimiter='\t'))
wanted=collections.defaultdict(list);already=set()
for r in rows:
 if r['layer']!='csv':continue
 flags=set(r['flags'].split(','))
 if flags&{'year','title-diff','edition','edition-field','format'}:already.add(r['book_id'])
 if flags&{'subtitle','volume'}:wanted[r['book_id']].append(r)
print('volume/subtitle only',len(set(wanted)-already))
for i,rs in wanted.items():
 if i in already:continue
 r=rs[0]
 print(f"{i} | {r['source_title']} | {r['source_publisher']} | {r['hold_reason']}")
