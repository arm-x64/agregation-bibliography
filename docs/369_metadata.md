# Revue ISBN 369

Base réelle archive checkpoint 368, manifeste `e34a4aa52e68e4a8cedb93eb871cb211a90ed6fa`. Projection dérivée vérifiée SHA-256 `6e29166bb6b4eb1ba8cc5e247ab2ea02b241ea2a0126792b38a86d23e613e2c1`.

55 identités de la file 368 (priorité5) examinées : 2 ISBN imprimés confirmés, 53 réserves individualisées. Les décisions figurent dans `data/review/editions-369.csv`, `data/review/isbn-review-369.csv`, `data/review/isbn-queue-369.csv`.

- 1823 Gonzague de Monicault, *L'épreuve écrite d'algorithmique X, ENS, ESPCI*, ISBN 9782311003505. Naereen PDF p.11 et sa source HTML associent le titre et l'auteur exacts au catalogue de l'ENS Rennes, notice 17964. BnF SRU ISBN retourne exactement une notice imprimée, `cb43529641k`, Vuibert 2012, même ISBN ; Sudoc ISBN2PPN retourne PPN 167625802. Les libraires datent le même identifiant de 2013, pas de date choisie. L'ancien Koha n'est pas récupéré, Sétif indexe une notice imprimée dont la page directe a renvoyé 503. Aucun ISBN distinct de manifestation concurrente sous ce titre exact retrouvé.
- 1866 Gilles Dowek (direction), *Une introduction à la science informatique : pour les enseignants de la discipline en lycée*, ISBN 9782866311889. Naereen PDF p.17 associe explicitement la citation au catalogue ENS Rennes (14813). BnF SRU titre+auteur retrouve une seule manifestation imprimée, `cb42507842f`, 2011 CRDP. La bibliographie INRIA donne même titre, ISBN et direction ; WorldCat et ENSFEA confirment l'identification imprimée. Les chapitres distribués librement par l'éditeur n'attestent pas d'autre ISBN numérique. Le crédit existant est préservé, on ne le réinterprète pas comme auteur unique.

Les deux ISBN sont valides et absents (équivalents ISBN10 compris). Aucune année, édition, autorité ou maison d'édition n'est modifiée. Les deux éditeurs NULL restent NULL, avec contrôle d'identité exact par EXCEPT et test de refus.

Les autres références Naereen sont liées à des PDF/DjVu précis sans ISBN numérique identifié, à des notices anciennes de bibliothèque non récupérées, ou à des ouvrages ayant plusieurs manifestations possibles (par exemple Stern et Dehornoy). Seules les métadonnées publiques et les bibliographies originales archivées ont été consultées ; aucun ouvrage PDF téléchargé. Les 23 références Patrois/Thiéry de ce lot sont des cours, textes, articles ou documents académiques (y compris les deux Patrois 2093/2096, et 2173 Thiéry) identifiables dans les audits 070/071 et les sources originales ; ne pas leur attribuer les ISBN d'ouvrages voisins. Les citations vagues de préparation ne déterminent pas un ouvrage ou une édition isolée.

Résultat : 744 ISBN présents, 1 576 absents ; 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File : 1 547 réserves concrètes, 29 identités encore à examiner ; aucune ligne historique ou A_REVOIR. Contrôle distinct : exactement 55 changements et 1 662 lignes inchangées.

## Reproduction et contrôle

- `python scripts/review/inspect_isbn_369.py`
- `python scripts/review/check_isbn_369_sru.py`
- `python scripts/review/check_isbn_369_monicault.py`
- `python scripts/review/isbn_queue_369.py ../catalogue368-reviewed.json`
- `python scripts/review/check_isbn_369_queue.py`
- `python scripts/review/build_metadata_369.py`
- `python scripts/review/metadata_369.py ../catalogue368-reviewed.json data/review/editions-369.csv`
- `python scripts/review/build_metadata_369.py finalize`
- `bash scripts/bash/restore_369_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg369-metadata-review-final2`

CSV SHA-256 canonique `77053a6c1191450ba46a69f8d2ff2d38d79963326cb144882af5a65a2e513daa`. Aucun export, push, déploiement ou contrôle live exécuté dans cette copie ; les validations de publication relèvent du responsable d'intégration.

PostgreSQL 17.12 restauré sur instance isolée : preview/application/annulation/rejeu, deux ISBN exacts, six refus attendus (dont modification d'un éditeur NULL et variante ISBN10), tous champs non concernés inchangés ; 21 empreintes protégées, 23 retrouvées après annulation ; graphe 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle. Exit 0 après correction de l'assertion du code retour de psql dans le pilote de test, sans relâcher les gardes.
