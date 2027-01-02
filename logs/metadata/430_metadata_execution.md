- Préservation locale explicite des 25 artefacts 429, commit et branche local-preserved-429; fetch et checkout exact cc4de2403dc2cf3b992c90ca102e057fb3c4f9aa réussis.
- SHA du catalogue et de la file de base vérifiés; écran daté 270 entrées. Recherche ciblée : titres Pearson L1/L3, Demailly, Barbe/Ledoux, Mérindol, Sage, AECF, FGN et Demazure. Autorité et original comparés. Recherche indépendante Arora/Barak et Remmert avec preuves institutionnelles nouvelles.
- `python scripts/review/screen_430_dated.py`, `python scripts/review/prepare_430.py`, `python scripts/review/decisions_430.py`, génération et contrôle de file : exit 0. Avertissement de chaîne regex lors de préparation, aucune erreur et SHA vérifiés.
- `python scripts/review/build_430_sql_tests.py` : exit 0. Fixture réelle 183, ISBN NULL muté vers valeur non NULL, et éditeur effectivement muté; six refus attendus.
- Test isolé `bash scripts/bash/restore_430_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin /tmp/pg430-metadata-review-final` : journal 430_metadata_test.txt.
- Success: 0 publication years and 5 edition labels, zero ISBN changes; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-02 13:05:21 UTC — validation exit 0. Reports retained in isolated scratch.

- PostgreSQL 17.12 : six refus attendus, 21+23 empreintes et rejeu inverse conformes, exit 0.
