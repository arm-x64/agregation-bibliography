# Revue ISBN 362

Base réelle : archive PostgreSQL 17 checkpoint 360, restaurée et vérifiée ; base documentaire : file 361 (revue sans migration) au commit `5ff994571edcb30c8983a683e5b6c154862b02c7`. Projection 360 vérifiée : SHA-256 `58733d072dad2bb2cec734bc5afdb78b3b50e7cb9b86f86a6d41d40da811c2ae`.

55 mentions historiques de priorité 5 relues (35 + 20) : 5 ISBN et 50 réserves documentées. Les sources originales agreg-maths.fr citent les titres et auteurs, sans préciser la manifestation. Pour les cinq ajouts, le titre et les crédits identifient le seul imprimé documenté par l'éditeur et une institution indépendante ; des recherches de manifestations concurrentes n'ont trouvé aucun autre identifiant valable pour le titre exact. Cela ne démontre ni l'exemplaire particulier ni l'année de tirage. Les mentions d'année et d'édition restent inchangées.

| Notice | ISBN | Justification |
|---|---|---|
| 252 Voedts | 9782729806668 | Ellipses et Mostaganem, cours MP-MP* ; divergence année 2001/2002 sans changement de date |
| 253 Elkik | 9782729813277 | Ellipses et USTO/Tizi Ouzou, Cours d'algèbre |
| 262 Jeanneret–Lines | 9782854287400 | Cépaduès broché et Batna/Chlef ; erreur de contrôle Relizane et titre distinct Guelma écartés |
| 281 Jacquet-Malo | 9782340017450 | Ellipses et acquisition IREM Strasbourg, Algèbre à l'agrégation |
| 338 Gras–Gras | 9782729819569 | Ellipses et USTO/BBA, Algèbre fondamentale - Arithmétique ; titre ultérieur distinct écarté |

Les liens exacts et les décisions sont dans `data/review/editions-362.csv` et `data/review/isbn-review-362.csv` ; `data/review/isbn-queue-362.csv` conserve les références de la revue précédente. Les autres notices restent sans ISBN si support, édition ou identité non discriminés ou si ISBN équivalent appartient déjà à une autre notice (aucune fusion). Salomaa 228 et Mercier 272 : preuve suffisante de l'œuvre, pas de preuve de manifestation unique.

Résultat : 732 ISBN présents et 1 588 absents ; 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File : 1 175 HOLD_CONCRET, 164 mentions historiques p5 à relire, 249 identités à préciser. Aucun A_REVOIR. Poursuivre les cohortes.

## Reproduction et contrôle

- `python scripts/review/isbn_queue_362.py ../catalogue360-root.json`
- `python scripts/review/build_metadata_362.py`
- `python scripts/review/metadata_362.py ../catalogue360-root.json data/review/editions-362.csv`
- `python scripts/review/build_metadata_362.py finalize`
- `bash scripts/bash/restore_362_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg362-metadata-review-final`

CSV SHA-256 canonique (lignes triées, champs séparés par TAB) : `4cd6f98b4d0d2c1f5c87c521913d64f7170b107acda18abee7c6794975ebe299`. SQL réversible : prévisualisation, application, annulation et refus de conflit (voir `sql/data/362_metadata*`). Le test PostgreSQL 17.12 a restauré l'archive 360, confirmé ses empreintes, validé exactement les cinq nouveaux ISBN et tous champs non concernés, 21 empreintes protégées, 107 dépendances, 267 couples accessibles, profondeur 6 et aucun cycle. Les cinq refus attendus ont été vérifiés ; l'annulation retrouve les 23 empreintes et le rejeu retrouve l'état modifié. Exit 0. Voir le journal d'exécution séparé. Aucun export, push, déploiement ou validation live exécuté dans cette copie.
