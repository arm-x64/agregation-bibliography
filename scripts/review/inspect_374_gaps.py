#!/usr/bin/env python3
import csv,re,collections
from pathlib import Path
repo=Path('../bib-373-metadata');q=list(csv.DictReader((repo/'data/review/isbn-queue-373.csv').open()))
base=[r for r in q if r['status']=='HOLD_CONCRET' and r['priority'] in {'2_PRINT_SANS_DATE','5_IDENTITE'} and not r['publication_year']]
print('Undated p2/p5:',len(base),collections.Counter(r['priority'] for r in base))
pat=re.compile(r'ISBN.*(non|aucun|pas)|pas.*ISBN|pas.*preuve|pas.*témoin|sans (preuve|témoin)|non vérifi|insuffisant',re.I)
# Focus on gaps rather than known duplicate alternatives. Other structural conflicts may remain in the screen and are held.
rows=[r for r in base if r['authors'] and r['publisher'] and not r['duplicate_candidates'] and pat.search(r['reason'])]
print('Evidence gaps with author/imprint:',len(rows))
skip={200,216,766,1210,2257,2282,2324,2337}
for r in rows:
 if int(r['book_id']) in skip:continue
 print(r['book_id'],r['title'],r['authors'],r['publisher'],r['edition_label'],r['volume'],r['reason'],r['original_citations'],r['evidence'],sep='\t')
