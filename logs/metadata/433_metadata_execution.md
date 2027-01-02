- Préservation locale explicite des 25 artefacts 432, commit et branche local-preserved-432; premier fetch local échec (référence pas encore disponible), second fetch et checkout exact 1a1f0501f9050ba326b51d6e22cdab1764f45866 réussis.
- SHA du catalogue et de la file de base vérifiés; écran daté 234 entrées. Recherche ciblée : Rombaldi, Cottrell, Allaire, Risler/Boyer, Casti, Silvester, Ramis, Rouyer, Pruneau; comparaison aux sources originales et aux nouvelles fiches Cépaduès des secondes éditions 2026. Cohorte indépendante Dieudonné, Riesz/Nagy et Cartan.
- `python scripts/review/screen_433_dated.py`, `python scripts/review/prepare_433.py`, `python scripts/review/decisions_433.py`, génération et contrôle de file : exit 0.
- `python scripts/review/build_433_sql_tests.py` : exit 0. Fixture réelle 873, ISBN NULL muté vers valeur non NULL, et éditeur effectivement muté; six refus attendus.
- Test isolé `bash scripts/bash/restore_433_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin /tmp/pg433-metadata-review-final` : journal 433_metadata_test.txt.
- Success: 0 publication years and 6 edition labels, zero ISBN changes; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-02 13:33:10 UTC — validation exit 0. Reports retained in isolated scratch.

- PostgreSQL 17.12 : six refus attendus, 21+23 empreintes et rejeu inverse conformes, exit 0.
