- Préservation locale explicite des 25 artefacts 431, commit et branche local-preserved-431; fetch et checkout exact 454ea99dba3a0758a1e52a66ca816aa2bd749871 réussis.
- SHA du catalogue et de la file de base vérifiés; écran daté 243 entrées. Recherche ciblée : FGN03, Bony, Rombaldi, Papadimitriou, Arnaudiès/Bertin, Lesieur/Temam/Lefebvre, Körner, Hindry, Hubbard/West. Autorité et original comparés. Cohorte indépendante Crochemore, Abiteboul, Van der Vaart et Dym/McKean.
- `python scripts/review/screen_432_dated.py`, `python scripts/review/prepare_432.py`, `python scripts/review/decisions_432.py`, génération et contrôle de file : exit 0.
- `python scripts/review/build_432_sql_tests.py` : exit 0. Fixture réelle 63, ISBN NULL muté vers valeur non NULL, et éditeur effectivement muté; six refus attendus.
- Test isolé `bash scripts/bash/restore_432_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin /tmp/pg432-metadata-review-final` : journal 432_metadata_test.txt.

- PostgreSQL 17.12 : six refus attendus, 21+23 empreintes et rejeu inverse conformes, exit 0.
