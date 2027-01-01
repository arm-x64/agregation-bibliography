# Revue ISBN 370 — fin de première file

Base réelle archive checkpoint 369, manifeste `f11066187c50f02655505790212bcf618f68a510`. Projection dérivée vérifiée SHA-256 `a0d468c85997ff7f94cbd8c3347b1d3a85e474ef857ec6648f2874427c39871f`.

Les 29 dernières identités actives de la file 369 ont été examinées : 1 ISBN retenu et 28 réserves concrètes. Les décisions figurent dans `data/review/editions-370.csv`, `data/review/isbn-review-370.csv` et la nouvelle file `data/review/isbn-queue-370.csv`.

- 3167 Brigitte Lucquin et Olivier Pironneau, *Introduction au calcul scientifique*, ISBN 9782225850172. La bibliographie originale Scribd archivée (CSV80) cite le titre français exact avec les initiales B. Lucquin et O. Pironneau et précise les chapitres I–III. BnF SRU ISBN10 identifie une notice imprimée unique `cb358070302`, Masson 1996, 351p. Sudoc ISBN2PPN retourne PPN003804151 ; les bibliothèques INRAE et ENSMA attestent le même imprimé. Les dates 1996/1997 n'établissent pas un autre ISBN. La traduction anglaise Wiley 1998 est distincte. Aucun autre ISBN français concurrent ni ISBN équivalent déjà attribué. Le crédit existant corrigé Brigitte est conservé, aucune année, édition ou maison d'édition n'est renseignée.
- La notice 3167 est seule du lot avec éditeur NULL, qui doit rester NULL. Le garde vérifie ce fait exactement et refuse une modification d'identité ou une variante ISBN10 déjà utilisée.
- Les autres citations Thiéry, Laura Gay, NewMegaMaths, cours Lamboley et Scribd ne suffisent pas à sélectionner une manifestation précise : agrégats, titres génériques, cours et annales en ligne, éditions multiples ou ISBN déjà attribués. Leichtnam 2279 peut renvoyer tant à une édition solo 1999 qu'à l'ancienne série Leichtnam/Schauer ; la citation abrégée ne tranche pas.

Résultat : 745 ISBN présents / 1 575 absents, 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File entièrement examinée : 1 575 réserves concrètes, aucune identité active, aucune ligne A_REVOIR ni mention historique. **Cela ne démontre pas l'épuisement des possibilités** : poursuivre la boucle avec les passes de recherche indépendantes prévues, sans répéter une réserve sans preuve nouvelle. Le contrôle distinct de la file confirme exactement 29 changements et 1 688 lignes inchangées.

## Reproduction et contrôle

- `python scripts/review/inspect_isbn_370.py`
- `python scripts/review/isbn_queue_370.py ../catalogue369-reviewed.json`
- `python scripts/review/check_isbn_370_queue.py`
- `python scripts/review/build_metadata_370.py`
- `python scripts/review/metadata_370.py ../catalogue369-reviewed.json data/review/editions-370.csv`
- `python scripts/review/build_metadata_370.py finalize`
- `bash scripts/bash/restore_370_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg370-metadata-review-final`

CSV SHA-256 canonique `e8810cc274027a447ed96b43f91074880d62f2bd38841f054d1e54f2b6b14a6f`. Aucun export, push, déploiement ou contrôle live exécuté dans cette copie ; les validations de publication relèvent du responsable d'intégration.

PostgreSQL 17.12 restauré sur instance isolée : preview/application/annulation/rejeu, un ISBN exact, six refus attendus, 21 empreintes protégées, 23 retrouvées après annulation ; graphe 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle. Exit 0. Tous les autres champs préservés.
