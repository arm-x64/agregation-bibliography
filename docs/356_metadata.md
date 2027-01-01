# Complétion des ISBN — checkpoint 356

## Périmètre et méthode

55 références `5_IDENTITE/A_REVOIR` suivantes, IDs 2083–2934 (35 + 20 revues indépendamment). Les CSV et HTML originaux conservés ont été consultés, notamment Thiéry, Laura Gay et NewMegaMaths ; certaines références Riche ne disposent que du CSV. Une citation générique ne prouve ni support ni impression. Les ajouts nécessitent un discriminant exact dans la source ou la seule manifestation papier documentée par l'éditeur et une bibliothèque indépendante, après recherche d'autres formats/éditions et vérification des doublons plausibles. Une recherche négative ne prouve pas l'absence de toute autre manifestation. Les 52 réserves sont documentées individuellement dans `data/review/isbn-review-356.csv`.

## Trois ajouts seulement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 2268 | 9782729819408 | De Koninck/Mercier, *1001 problèmes en théorie classique des nombres*, titre français et deux crédits exacts dans Laura Gay. Ellipses seul imprimé 2004 documenté (POD même ISBN, sans offre numérique distincte), catalogues USTO et Guelma, bibliographie du coauteur. Version anglaise distincte exclue. |
| 2309 | 9782729818623 | Debeaumarché, *Manuel de mathématiques*, volume 1, analyse et géométrie différentielle. Le groupe de volumes 1, 3 et 4 de la source est identifié en revue 073. Ellipses MPSI-PCSI seul papier 2004 documenté, BnF ISBN10 exact en broché et Sétif ISBN13 sur exemplaire imprimé. Volume4 2311 reste en réserve avec citation 343 apparentée. |
| 2518 | 9782729887643 | Pichon, *Les courbes dans le plan et dans l'espace*. Titre exact dans récit de lecture personnel NewMegaMaths, seul imprimé Ellipses documenté et catalogues physiques Guelma 1987 et USTO. Pas de concurrent ni équivalent identifié. |

Aucun champ d'année, numéro d'édition, titre, crédit, domaine, source, stock ou relation n'a été changé. Exemples de réserves : 2182 Chvátal deux reliures dès 1983 ; 2238–2252 séries FGN anciennes, éditions et identifiants multiples ; 2257 Arnaudiès/Delezoide/Fraysse, ISBN candidat éditeur mais manque d'une corroboration institutionnelle exacte ; 2260 Berhuy deux éditions distinctes ; 2282 Mercier ISBN commercial mais manifestation unique non établie ; 2323 Hermann papier et PDF distincts ; 2934 Paugam papier corroboré, citation générique sans preuve de manifestation unique. Aucun transfert ou fusion. Les motifs et sources exacts figurent au CSV de revue.

## Résultat et vérifications

Base publiée 355 `348fa46abd9a0dee62667e85e37b4b9ecd2e2efc`, projection de travail dérivée du 354 public et des trois ajouts 355, SHA-256 `5aff9158938de3688436d42e3ee1fb440fe881cdd8d53e265d583352916408cc`. Dump 355 restauré indépendamment avant application. SHA-256 canonique du lot `7e05ba08baefa7268fc561b277c129a0acdcb92adc185f81372e2a2afb73e7f1`.

- 2 320 notices, 3 221 liens sources, 717 ISBN renseignés et 1 603 absents. 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales : 114 ajouts cumulés, 876 réserves concrètes, 439 mentions historiques à relire (137 priorité4, 302 priorité5), 39 références à examiner priorité5, 249 identités à préciser. Les autres cohortes restent à examiner, sans réitérer une réserve sans preuve nouvelle.
- PostgreSQL 17.12 : archive 355 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Le véritable point d'entrée de migration/restauration est exercé. Voir `logs/metadata/356_metadata_execution.md` pour le résultat final : application exacte, 21 empreintes protégées, annulation avec 23 empreintes identiques à la base, réapplication identique (exit 0).

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante ; le déploiement 356 reste hors périmètre de la validation.
