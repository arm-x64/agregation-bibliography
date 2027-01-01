#!/usr/bin/env python3
import csv,re,json,hashlib
from pathlib import Path
repo=Path('../bib-372-metadata');raw=Path('../catalogue372-reviewed.json').read_bytes();assert hashlib.sha256(raw).hexdigest()=='101e2a3d5fc4b43c393fc2d479f23fddcf5d61dac19f475230c79811ba368d26';d=json.loads(raw);assert d['version']==372
rows=list(csv.DictReader((repo/'data/review/isbn-queue-372.csv').open()));skip={1619,1816,2210,2513,403,2171,2458,3159,2999,1836,1862};
for r in rows:
 if r['status']!='HOLD_CONCRET' or not r['publication_year'] or int(r['book_id']) in skip:continue
 reason=r['reason'];
 if not re.search(r'décision historique de support/édition incertaine|preuve.*(insuffis|manquante|absen|indépendante|retrouv)|absence.*(preuve|témoin)|pas de témoin|aucun témoin|aucune corroboration|pas de preuve|aucun témoin|seulement.*(vendeur|librair|retailer)',reason,re.I):continue
 print(r['book_id'],r['title'],r['authors'],r['publisher'],r['publication_year'],r['edition_label'],reason,r['original_citations'],r['evidence'],sep='\t')
