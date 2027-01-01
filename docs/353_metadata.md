# Complétion des ISBN — checkpoint 353

## Périmètre et méthode

Premières 55 notices de priorité `5_IDENTITE` encore `A_REVOIR` dans `data/review/isbn-queue-352.csv`, jusqu'à l'ID 402, en deux cohortes indépendantes (35 + 20). Les lignes de la liste agreg-maths.fr comportent le titre et les crédits, mais ni ISBN ni mention de support. Le HTML archivé ne renvoie qu'aux pages de références du site ; les pages consultées recensent les leçons, non des manifestations. Une recommandation générique n'est pas assimilée à la preuve d'un exemplaire papier. Pour les ajouts, la recherche identifie une manifestation physique unique documentée par l'éditeur (ou auteur et catalogue éditorial) et au moins un catalogue institutionnel, sans autre édition/support trouvé et sans notice concurrente ni collision ISBN-10/13. Cette recherche ne prétend pas prouver l'inexistence d'une manifestation non répertoriée. Les 50 autres notices restent sans ISBN ; les raisons et citations individuelles sont conservées dans `data/review/isbn-review-353.csv`.

## Cinq ajouts uniquement

| Notice | ISBN | Justification |
| --- | --- | --- |
| 268 | 9782916352336 | *Modules sur les anneaux commutatifs : cours et exercices*, Díaz-Toca, Lombardi, Quitté. Titre et trois auteurs de l'original, catalogue éditorial 2014 et communiqué, ENP et USTO papier. |
| 327 | 9782340005242 | *Calcul infinitésimal*, Jean-Marc Garnier. L'original inverse les champs titre/auteur, identité corrigée antérieurement ; Ellipses et Sétif, imprimé 2015. |
| 349 | 9782916352756 | *Petit compagnon des nombres et de leurs applications*, Pascal Boyer. Auteur, catalogue éditorial, acquisition IREM 2019 avec ISBN et format papier, libraire confirmait le même identifiant. |
| 369 | 9782842252922 | Szpirglas, *Algèbre, vol. 2. Groupes*, Cassini 2021, BnF broché, ESTIN. Distinct du volume Pearson L3 complet. |
| 394 | 9782916352848 | Eiden, *Espaces vectoriels euclidiens*, BnF dépôt légal 2020, Temouchent, liste de nouvelles acquisitions jury 2022, même titre. |

Le contrôle des crédits par auteur a repéré des doublons plausibles que l'index automatique n'indiquait pas (322/2304, 343/2311, 264/2959 et 358/2069) : tous sont maintenus en réserve, sans attribution arbitraire. Les autres motifs comprennent les reliures concurrentes, les versions papier/numérique, les éditions ou notices agrégées et les titres trop abrégés. La liste n'est pas un inventaire physique. Aucune modification du titre, des crédits, du support, de l'année, du numéro d'édition, des données de source ou du stock.

## État et validations

Base publiée 352 `cc3bd8726972339782f3ff810ad623217b93cd16`, source `9dc67d18e05d3d925de93f1889801fbe637fa632`, projection de travail dérivée du 351 vérifié + deux ajouts 352, SHA-256 `8d6ad80b814f7ccda4d77c4e6a7aa562827cbe3e97ccca2a213bea050466a634`. L'archive 352 a été restaurée indépendamment ; le test vérifie les identités et anciennes valeurs en base. Le SHA-256 canonique du lot est `1245ba92e902bf63480ec33de87eae833ec48598b978974538da60a75cf82423`.

- 2 320 notices, 3 221 liens sources, 703 ISBN renseignés et 1 617 absents ; exactement cinq champs ISBN remplis, aucun autre champ modifié.
- 64 domaines, 1 328 années et 1 960 éditions non renseignés, inchangés.
- 107 dépendances, 267 couples accessibles, profondeur 6, aucun cycle.
- Sur les 1 717 lignes initiales de la file : 100 ajouts cumulés, 725 réserves concrètes, 439 mentions historiques à relire (137 priorité 4, 302 priorité 5), 204 références à examiner priorité 5 et 249 identités à préciser. Les prochaines références de la cohorte restent à examiner, sans réitérer les réserves sans preuve nouvelle.
- PostgreSQL 17.12 : archive 352 SHA valide, prévisualisation sans écriture ; cinq refus attendus (identité/provenance, collision ISBN-10 équivalente, annulation prématurée, répétition, modification manuelle). Application exacte, protection des champs non ciblés et 21 empreintes, contrôle du graphe, annulation avec 23 empreintes identiques à la base, réapplication identique : succès (exit 0). Le véritable point d'entrée de migration/restauration a été exercé. Voir `logs/metadata/353_metadata_execution.md`.

Aucune publication distante, export, modification du site ni de ses données personnelles n'est exécutée par cette revue indépendante. Le déploiement 353 reste hors du périmètre de cette validation PostgreSQL.
