# Journal A2

- `python scripts/review/inspect_372_digital.py > logs/metadata/372_digital_inspection.txt` : exit0, 35 notices HOLD de priorité3, citations brutes inspectées avec séparateurs CSV détectés.
- `python scripts/review/check_372_digital_authorities.py > logs/metadata/372_authority_results.txt` : exit0; BnF titre/ISBN et Sudoc ISBN2PPN, résultats exacts conservés. BnF 971 imprimé, Sudoc deux PPN numériques dont un autre titre ; 1718 imprimé. Sudoc 503 pour 1708, autres preuves suffisantes.
- `python scripts/review/check_372_archive_residual.py > logs/metadata/372_archive_residual.txt` : exit0, 15 identifiants résiduels distincts, aucune collision pour 971/1708.
- `python scripts/review/check_372_google_metadata.py > logs/metadata/372_google_metadata.txt` : HTTP429 (script traite erreur, exit0), pas de nouvelle requête.
- `python scripts/review/check_372_sudoc.py > logs/metadata/372_sudoc_details.txt` : exit0; exact 971 193845849 électronique et imprimé lié, autre PPN 284599417 titre distinct; 1718 PPN248809377 imprimé. Seulement données publiques de catalogue, aucun accès aux ouvrages.
- Recherche web publique ciblée par docID, titre et ISBN: 1708 confirmé par ScholarVox même docID + éditeur + distribution PDF ; 971 Google Books et Sudoc ; 1718 éditeur et autorités papier seulement. Tous les résultats et motifs résiduels sont dans `docs/372_digital_audit.md`.
