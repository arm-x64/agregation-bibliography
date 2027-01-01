#!/usr/bin/env python3
"""Compare original qualifiers against recorded reasons, without interpreting year newly inferred."""
import csv,re,collections,unicodedata
from pathlib import Path
def norm(s):return ' '.join(re.findall(r'[a-z0-9]+',unicodedata.normalize("NFKD",s.casefold()).encode('ascii','ignore').decode()))
rows=list(csv.DictReader(Path('logs/metadata/378_discriminator_screen.tsv').open(),delimiter='\t'))
wanted=collections.defaultdict(list)
for r in rows:
 f=r['flags'].split(',')
 if not set(f)&{'title-diff','year','edition','edition-field','volume','format','subtitle'}:continue
 if r['layer']=='csv_repaired':continue # repaired row numbering may differ; separate verification below
 wanted[r['book_id']].append(r)
print('direct original source qualifiers',len(wanted))
for i,rs in wanted.items():
 if not any(set(r['flags'].split(','))&{'title-diff','year','edition','edition-field','format'} for r in rs):continue
 r=rs[0]
 print(f"{i} | {r['normalized_title']} | "+' ; '.join(f"{r['source_title']} ({r['source_year']}/{r['source_edition']}) [{r['flags']}]" for r in rs)+" | "+r['hold_reason'])
