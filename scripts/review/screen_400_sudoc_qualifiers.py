import csv,re
from pathlib import Path
ids={int(r['book_id']) for r in csv.DictReader(open('data/review/date-edition-queue-399.csv')) if r['field']=='edition_label' and r['status']=='A_REVOIR' and r['isbn'] and int(r['book_id'])>=2500}
for p in Path('logs/metadata').glob('39[012]_sudoc_authority.txt'):
 for b in p.read_text().split('\n---\n'):
  m=re.search(r'^([0-9]+) \|',b,re.M)
  if m and int(m[1]) in ids:
   q=[r for r in b.splitlines() if re.match(r'^20[05]|^30[45]|^010|^214|^210|^https://',r)]
   if any(re.match(r'^20[5]|^30[45]',r) for r in q):print(p.name,m[1],b.splitlines()[0],'\n'+'\n'.join(q)+'\n---')
