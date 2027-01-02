import csv,re
from pathlib import Path
for r in csv.DictReader(Path('data/review/date-edition-queue-417.csv').open()):
 if r['field']=='edition_label' and r['status']=='A_REVOIR' and not r['isbn'] and re.search('Springer',r['publisher']+' '+r['isbn_hold_reason'],re.I):print(r['book_id'],r['title'],r['authors'],r['publisher'],r['isbn_hold_reason'],r['citations'],sep=' | ')
