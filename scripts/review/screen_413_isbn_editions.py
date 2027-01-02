import csv,json
b={x['book_id']:x for x in json.load(open('../catalogue412-root.json'))['books']};q=list(csv.DictReader(open('data/review/date-edition-queue-412.csv')));a=[r for r in q if r['field']=='edition_label' and r['status']=='A_REVOIR' and r['isbn']];print(len(a));
for r in a[:95]:
 x=b[int(r['book_id'])];print(x['book_id'],x['isbn'],x['publication_year'],x['title'],x['authors'],x['publisher'])
