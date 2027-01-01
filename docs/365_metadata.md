# Revue ISBN 365

Base réelle : archive checkpoint 363, restaurée et vérifiée ; base documentaire : revue 364 sans migration, commit `664b6d87cfd25a4a48a45d284ebce9d5b433e543`. Projection 363 SHA-256 `3871b126d5c41f4f5e8b35593fea595268873bfc074ead61c5d03894e94e7800`.

Les 54 dernières mentions historiques p5 ont été relues (34 + 20) : 1 ISBN retenu, 53 réserves concrètes. Les références et décisions sont dans `data/review/editions-365.csv`, `data/review/isbn-review-365.csv` et la nouvelle file `data/review/isbn-queue-365.csv`. Le reste des métadonnées et les sources sont préservés.

- 2983 Arthur Engel, *Processus aléatoires pour les débutants*, ISBN 9782842250904. La référence ENS Cachan de 2019 cite exactement ce titre ; la manifestation Cassini 2011 est le seul imprimé documenté sous ce titre précis. CEDIC 1978 publiait le texte dans un volume sous le titre distinct *L'enseignement des probabilités et de la statistique*, tome 2. APMEP confirme la réédition de 2011 avec son ISBN, le catalogue CU Aflou confirme l'exemplaire imprimé. Aucun support ou autre ISBN du titre exact trouvé, aucun équivalent ni autre notice concurrente. Le champ éditeur initialement NULL, l'année et l'édition restent inchangés. Le garde vérifie que le seul éditeur NULL du lot est la notice 2983 et compare la valeur NULL par EXCEPT ; le test négatif refuse une modification d'éditeur non autorisée.
- Les références de Patrois et Thiéry pointent vers des documents non commerciaux ou des manifestations électroniques différentes ; les collections ou agrégats et notices génériques de Laura Gay et NewMegaMaths ne permettent pas de choisir arbitrairement un ISBN. Albert 2324 a deux EAN cités ; Choquet-Bruhat 2337 a un numéro plausible sans attestation primaire exacte de l'identifiant ; Maltey 2179 a un imprimé documenté mais les preuves ne fixent pas la manifestation source. Ne pas transférer aucun ISBN déjà attribué à une autre notice.

Résultat : 737 ISBN présents / 1 583 absents, 2 320 notices, 3 221 citations, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL. File : 1 334 réserves concrètes, plus aucune mention historique à relire, 249 identités à préciser (32 priorité2, 41 priorité4, 176 priorité5). Aucun A_REVOIR. La boucle ne doit pas s'arrêter tant que ces identités restent à examiner.

## Reproduction et contrôle

- `python scripts/review/isbn_queue_365.py ../catalogue363-root.json`
- `python scripts/review/build_metadata_365.py`
- `python scripts/review/metadata_365.py ../catalogue363-root.json data/review/editions-365.csv`
- `python scripts/review/build_metadata_365.py finalize`
- `bash scripts/bash/restore_365_metadata_test.sh ../pg331-review/root/usr/lib/postgresql/17/bin ../pg365-metadata-review-final`

CSV SHA-256 canonique `f3159c6cd102955676272d710b3c5dafcedf58762d09d141cb433bbd2d7182bc`. PostgreSQL 17.12 restauré sur une instance isolée : preview/application/annulation/rejeu, un ISBN exact, six refus attendus dont altération éditeur NULL et variante ISBN10, tous champs non concernés inchangés ; 21 empreintes protégées, 23 retrouvées après annulation, graphe 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle. Exit 0. Aucun export, push, déploiement ou contrôle live exécuté dans cette copie.
