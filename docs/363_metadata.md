# Revue ISBN 363

Base : manifeste 362 `0b4253c4cf5101df3517f2417efa98def741fd15`, projection de référence dérivée et vérifiée SHA-256 `338267461abf33476ff5b2e2149248d5519d3f022c99e605e92c8dda99dade99`. Archive 362 PostgreSQL 17 restaurée et vérifiée.

55 mentions historiques p5 relues (35 + 20) : 4 ISBN ajoutés, 51 réserves concrètes. Les ISBN sont uniquement ceux des manifestations identifiées ; aucun autre champ ne change.

| Notice | ISBN | Discriminant |
|---|---|---|
| 400 FGN vol.6 | 9782842252465 | Original explicitement « nouvelle édition » et volume6, Cassini nouvelle série et exemplaire BBE imprimé |
| 426 FGN vol.1 | 9782842252410 | Original « nouvelle édition », Cassini, IREM Strasbourg et BBE exemplaire imprimé |
| 433 FGN vol.7 | 9782842252472 | Original « nouvelle édition », Cassini et BBE exemplaire imprimé |
| 1385 Debreil–Mneimné | 9782916352855 | Article original Animathor publié et modifié le 15/10/2025, donc édition 2020 et non réédition 2026 ; ISBN du front matter éditeur, acquisition Sorbonne 2020 |

Le plan Cassini distingue la série numérotée de la précédente (Algèbre/Analyse). Les notices 3071, 3076, 3077 issues d'une citation agrégée ne discriminent pas une série : elles restent en réserve. Le volume 2, notice 427, ne reçoit pas l'identifiant déjà sur 1007. Pour 400 le champ éditeur est NULL dans le catalogue, ce qui ne contredit pas les preuves externes ; le nouveau SQL contrôle explicitement que seul 400 a un éditeur NULL dans le CSV, inclut l'éditeur dans l'identité comparée par `EXCEPT` (égalité NULL-safe), et le canonise en champ vide comme Python. Il ne remplit pas ce champ. Le test supplémentaire simule une mutation de l'éditeur NULL et vérifie le refus d'appliquer le lot. Pour 1385 la date de la **citation** exclut la manifestation 2026 ; aucune date de publication ni édition n'est déduite dans la notice. Les autres métadonnées et le graphe sont préservés.

Les liens précis sont dans `data/review/editions-363.csv`, `data/review/isbn-review-363.csv` et la file `data/review/isbn-queue-363.csv`, qui conserve les références historiques. Les identifiants équivalents ISBN-10 et ISBN-13 existants ne sont pas transférés. Les sources sans discriminateur, documents agrégés, multiples impressions ou supports restent en réserve.

Résultat : 736 ISBN présents et 1 584 absents, 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File : 1 226 réserves concrètes, 109 mentions historiques p5, 249 identités à préciser. Aucun A_REVOIR. Poursuivre la recherche.

## Reproduction et contrôle

- `python scripts/review/isbn_queue_363.py ../catalogue362-reviewed.json`
- `python scripts/review/build_metadata_363.py`
- `python scripts/review/metadata_363.py ../catalogue362-reviewed.json data/review/editions-363.csv`
- `python scripts/review/build_metadata_363.py finalize`
- `bash scripts/bash/restore_363_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg363-metadata-review-final`

CSV SHA-256 canonique `501f675d628bcf4f839fc693861656ee3744da71781abf748455280f1bd3ffef`. PostgreSQL 17.12 restauré sur une instance isolée : preview, application, annulation et rejeu réussis, six refus attendus (notamment altération d'éditeur initialement NULL, ISBN-10 équivalent, identité et état antérieur), tous champs non concernés inchangés, 21 empreintes protégées et 23 retrouvées après annulation, graphe 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle. Exit 0. Aucun export, push, déploiement ou contrôle live exécuté dans cette copie.
