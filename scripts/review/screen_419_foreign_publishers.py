import csv,re
from pathlib import Path
for r in csv.DictReader(Path('data/review/date-edition-queue-418.csv').open()):
 if r['field']=='edition_label' and r['status']=='A_REVOIR' and not r['isbn'] and re.search(r'Cambridge|\bAMS\b|\bSIAM\b|American Mathematical|Dover|Princeton|Oxford University|Routledge|Chapman & Hall|\bMIT Press\b',r['publisher']+' '+r['isbn_hold_reason'],re.I):print(r['book_id'],r['title'],r['authors'],r['publisher'],r['isbn_hold_reason'],r['citations'],sep=' | ')
