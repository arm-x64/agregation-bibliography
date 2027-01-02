- Préservation locale explicite des 25 artefacts 428, commit et branche local-preserved-428; premier fetch local échec (référence pas encore disponible), second fetch et checkout exact 58eb882136e5abe688d888b773297866dad5700e réussis.
- SHA du catalogue et de la file de base vérifiés; écran daté 280 entrées. Recherche ciblée : Garey/Johnson, Norris, Rodot, Rombaldi, Bruce/Giblin/Rippon, Yebbou, Testard, Queysanne; autorité et original comparés. Trois nouvelles preuves nationales de dates et deux preuves d'original français fournies par cohorte indépendante.
- `python scripts/review/screen_429_dated.py`, `python scripts/review/prepare_429.py`, `python scripts/review/decisions_429.py`, génération et contrôle de file : exit 0.
- `python scripts/review/build_429_sql_tests.py` : exit 0. Fixture réelle ISBN 490, mutation effective ISBN et éditeur; six refus attendus.
- Test isolé `bash scripts/bash/restore_429_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin /tmp/pg429-metadata-review-final` : journal 429_metadata_test.txt.
- Success: 3 publication years and 4 edition labels, zero ISBN changes; 21 protected fingerprints, all unmodified catalogue fields, unchanged graph, 6 expected refusals, preview, undo, replay, all 23 fingerprints matched on reverse. No export or deployment; combined checkpoint owner handles those.
- 2027-01-02 12:53:25 UTC — validation exit 0. Reports retained in isolated scratch.

- PostgreSQL 17.12 : six refus attendus, 21+23 empreintes et rejeu inverse conformes, exit 0.
