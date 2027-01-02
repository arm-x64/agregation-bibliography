import csv
q=list(csv.DictReader(open('data/review/date-edition-queue-412.csv')))
for r in q:
 if r['field']=='publication_year' and r['isbn'] and r['status']=='A_REVOIR':print(r['book_id'],r['isbn'],r['title'],r['authors'],r['publisher'],r['reason'])
