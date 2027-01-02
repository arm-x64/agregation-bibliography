import csv,re,json,hashlib
from pathlib import Path
from collections import Counter
p=Path('../catalogue394-root.json')
assert hashlib.sha256(p.read_bytes()).hexdigest()=='7cbb515d84ff6eacc57da7fec3fb1558051d16a509f704b284f3cc06e7153a8f'
books={str(b['book_id']):b for b in json.loads(p.read_bytes())['books']}
old=set(l.split(' | ')[0].strip() for l in Path('logs/metadata/393_single_year_hold_candidates.txt').read_text().splitlines())
q=list(csv.DictReader(open('data/review/date-edition-queue-394.csv')))
c=Counter(); out=[]
for r in q:
    if r['field']!='publication_year' or r['status']!='A_REVOIR' or r['isbn']: continue
    i=r['book_id'];b=books[i];c['missing_year_noisbn']+=1
    if i in old: c['previous_lexical_cohort']+=1;continue
    if b['edition_label']: c['edition_qualified_separate']+=1;continue
    if not b['publisher'] or not b['authors']: c['no_author_or_publisher']+=1;continue
    if re.search(r'\b(?:18[5-9][0-9]|19[0-9]{2}|20[0-2][0-9])\b',r['isbn_hold_reason']): c['possible_year_token']+=1;continue
    if len(b['title'].split())<4: c['short_title']+=1;continue
    c['distinctive_title_candidate']+=1
    out.append(' | '.join(str(x or '') for x in (i,b['title'],b['authors'],b['publisher'],b['volume'],r['isbn_hold_reason'],r['citations'])))
Path('logs/metadata/395_noisbn_candidates.txt').write_text('\n'.join(out)+'\n')
print(c)
