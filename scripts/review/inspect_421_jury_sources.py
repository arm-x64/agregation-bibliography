"""Extract the original semicolon-delimited jury citation rows."""
import csv
from pathlib import Path
p=Path('data/csv/agreg.org__data__uploads__rapports__rapport_2026.csv')
with p.open(encoding='utf-8-sig',newline='') as f:
 rows=list(csv.DictReader(f,delimiter=';'))
for i,row in ((611,144),(797,300),(798,300),(799,300)):
 r=rows[row-1]
 print(i,row,r['Auteurs'],r['Titre et tomes'],r['Éditeur (extraction OCR)'])
