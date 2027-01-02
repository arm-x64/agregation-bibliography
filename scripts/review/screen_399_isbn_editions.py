import csv
with open('data/review/date-edition-queue-398.csv') as f:
    for r in csv.DictReader(f):
        if r['field']=='edition_label' and r['status']=='A_REVOIR' and r['isbn'] and int(r['book_id'])>=2500:
            print(' | '.join(r[x] for x in ('book_id','isbn','title','authors','publisher','citations')))
