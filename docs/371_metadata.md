# Checkpoint 371 : ISBN confirmés lors des passes de contrôle transversales

Base : manifeste 370 `bb63e9479b569568e90ce1708071099a50f184b4`, projection dérivée SHA-256 `7241c8e8973b6d2874d4e6dd9efe8bbfbd73ccf9a0e2a7079121157086e0dc64`. La première file de revue était entièrement classée en décisions concrètes (1 575 HOLD), mais les deux passes indépendantes ont apporté des preuves nouvelles : elles ne constituent pas deux recherches sans résultat.

| Notice | ISBN13 | Discriminant nouveau |
|---:|---|---|
| 228 | 9782200210632 | Salomaa, BnF exact ISBN10, unique imprimé français Armand Colin 1989, témoin 2iE |
| 1227 | 9782711770854 | Girardin-Limnios, Lyon papier, BnF et Sudoc précis 2001, nouveau titre 2008 distinct |
| 1379 | 9783540423355 | Gianella/Krust/Taïeb/Tosel, Springer page exacte désormais accessible, seul souple, deux fonds universitaires |
| 1625 | 9782225824883 | Ramis/Deschamps/Odoux, citation 1991 Masson, Sudoc UNIMARC édition et ISBN exacts, BnF |
| 1700 | 9782100859474 | Ramis-Warusfel, document numérique 88947406 exact, édition 4 confirmée par NEOMA, eISBN PDF unique éditeur |
| 1995 | 9782340120846 | Lévy, PDF source p4 imprimé 2026 avec lien ISBN, éditeur et déclaration BnF |
| 1998 | 9782340099791 | Kieffer 2025 2e, PDF source p5 imprimé 689p lien ISBN et éditeur, citation CY papier |
| 2179 | 9782287597084 | Maltey, BnF unique imprimé français + CD-ROM, deux institutions, original titre exact |

Preuves détaillées et URLs dans `data/review/editions-371.csv`, `isbn-decisions` et rapport de la passe A (`docs/371_archive_audit.md`), ainsi que la [passe B](371_authority_audit.md). Les huit ISBN sont ajoutés exclusivement aux lignes déjà existantes ; ni auteur, ni année, ni édition, ni éditeur, ni source, ni stock, ni sujet ne sont modifiés. Les mentions d'édition/année dans les preuves caractérisent les manifestations et non des réimpressions particulières. Identifiants ISBN10/13 équivalents contrôlés globalement. Les réserves non résolues, notamment les sources mêlant papier et numérique et les titres incomplets, demeurent strictement inchangées.

Avant : 745 ISBN renseignés, 1 575 NULL. Après : 753 et 1 567 respectivement. 2 320 notices, 3 221 liens sources, 64 sujets NULL, 1 328 années NULL, 1 960 éditions NULL et graphe 107 dépendances/267 couples/absence de cycle inchangés. Le registre conserve les motifs antérieurs : 8 seules modifications ciblées de HOLD_CONCRET à AJOUT_371, 1 709 lignes du registre inchangées ; aucun nouveau tri automatique des réserves.

## Reproduction

`python scripts/review/build_metadata_371.py` puis `python scripts/review/metadata_371.py ../catalogue370-reviewed.json data/review/editions-371.csv` ; `python scripts/review/isbn_queue_371.py ../catalogue370-reviewed.json`; `python scripts/review/check_isbn_371_queue.py`; `python scripts/review/build_metadata_371.py finalize`. SHA canonique (lignes triées, colonnes tabulées) : `4efb590bbf058c71affbd38aa882c27e07518e81595031d72c6e0f843f4834a9`. Tous ces scripts ont été exécutés exit 0. Le script de validation autonome restaure le dump 370 PostgreSQL 17.12 propre, exécute prévisualisation, application, six refus attendus, annulation et réapplication, compare les 21 empreintes protégées et les 23 empreintes au retour. Voir le journal d'exécution de ce lot pour résultat final. Aucun export ni déploiement par cet agent ; publication effectuée séparément.
