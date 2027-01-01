# Checkpoint 339 — métadonnées bibliographiques (lot indépendant)
Base publique : checkpoint 338, main 8bc830b56c7fee77d56fffadfcb941718a8fb024, source fe39dc6a386440bb1e10435fc3a75f37604f552a. Projection catalogue SHA-256 95de4541d91c66a848f67d0229ad5534f59e6ca686b1d351a19fa2763fb3565c.

- 2027-01-01 16:35:55 UTC : python scripts/review/339_original_citations.py ../catalogue338.json 403 843 850 1090 1240 1328 1619 1817 1836 1862 1940 1995 1998 2171 2210 2215 2513 2569 2636 2909 2999 ; retour 0, lignes sources brutes inspectées sans mutation.
13 23108dea20bc01ae1fc3c99d031074f8b8067b5419cd7769bcda427e996ebc72
ISBN: 13 year: 0 edition: 0

- 2027-01-01 16:38:50 UTC : python scripts/review/metadata_339.py ../catalogue338.json data/review/editions-339.csv ; retour 0, aucun changement distant.
- 2027-01-01 16:39:13 UTC — `bash scripts/bash/restore_339_metadata_test.sh /workspace/scratch/f5694eebb020/pg331-review/root/usr/lib/postgresql/17/bin /workspace/scratch/f5694eebb020/pg339-metadata-review` started, base 8bc830b56c7fee77d56fffadfcb941718a8fb024.
- Success: 13 ISBN only; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 5 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-01 16:39:36 UTC — validation exit 0. Reports retained in isolated scratch.

- 2027-01-01 16:40:35 UTC : revue des PDF originaux dans le dépôt avec pdfinfo -url (Naereen) et pdftotext -layout (Malle Lyon, Naereen et bibliothèque Rennes A), constat du lien ENS Rennes 16641, cotes physiques et deux années Monier, titre du rapport 2007 ; aucune mutation.
