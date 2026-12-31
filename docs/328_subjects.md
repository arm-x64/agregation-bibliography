# Migration 328 · Domaines des ouvrages du parcours

Après [327](327_study_paths.md), 13 des 28 ouvrages reliés par des prérequis n’avaient aucun domaine. Le [CSV des décisions](../data/review/domaines-328.csv) comble ces 13 lacunes. Les 15 autres classements du parcours restent inchangés. Chaque ligne cite la source de l’édition et le contenu qui motive le choix.

## État des lieux

Le [test du 30 décembre 2026 à 22 h 31 UTC](https://github.com/arm-x64/agregation-bibliography-ie/actions/runs/52853610191/job/163617166251) et le [JSON 326](https://github.com/arm-x64/agregation-bibliography-ie/blob/6adaa7019ec8b4ad77556d0d78abeaba1625221b/client/catalogue.json) donnent les mêmes effectifs. La migration 327 ajoute huit liens sans toucher aux livres. Le dump et le manifeste distribués restent au niveau 326.

| Indicateur | 326 | 327 | 328 testé |
| --- | ---: | ---: | ---: |
| Notices | 2 316 | 2 316 | 2 316 |
| Domaine renseigné | 661 | 661 | 674 |
| Domaine SQL NULL | 1 655 | 1 655 | 1 642 |
| Libellés distincts | 230 | 230 | 233 |
| Livres reliés avec domaine | 9/22 | 15/28 | 28/28 |

Aucune chaîne vide ou blanche dans le JSON. Sur 230 libellés, 144 n’apparaissent qu’une fois. Des synonymes séparent des recherches exactes, par exemple Analyse (43) et Analysis (21), Algèbre (41) et Algebra (21). La casse sépare même « Analyse et probabilités » (19) et « Analyse et Probabilités » (6). D’autres valeurs décrivent un niveau (Transition L3-M1, 14), une rubrique d’import (Mathématiques > Divers (non triés), 12) ou plusieurs matières. Une recherche exacte et un filtre général donnent donc des résultats différents.

## Nomenclature pour les prochains lots

Le champ texte `book_record.subject` décrit le contenu. Employer le libellé français le plus précis qui soit attesté et réutiliser les formes existantes cohérentes. Pour deux axes centraux, les séparer par un point-virgule et une espace, le second commençant par une minuscule. Un chapitre isolé, le niveau, la mention du concours et les prérequis ne justifient pas un domaine. Garder les précisions dans le CSV. En cas de doute sur le contenu ou l’édition, laisser la notice à examiner. Aucun reclassement automatique des valeurs historiques.

Les numéros renvoient au [programme externe de mathématiques 2027](https://www.devenirenseignant.gouv.fr/media/20311/download). Les correspondances avec les [rubriques Draw.io](../data/drawio/mathematics-roadmap.drawio) sont éditoriales. Les titres du programme indiquent des usages possibles, sans prétendre qu’un ouvrage couvre toute une question du concours.

| Famille et formes à employer | Repères Draw.io | Programme ou usage |
| --- | --- | --- |
| Algèbre, Algèbre linéaire | H110, X24 et Z49, H127 | 1 à 4, option C selon le contenu |
| Théorie des nombres | H70, X73 | 3, arithmétique et option C |
| Géométrie, Géométrie différentielle | H85, X188, T5 | 5 et 9.3 |
| Analyse réelle, Analyse complexe, Analyse fonctionnelle | H63, H138, H147, X1 | 6 à 8, 10 |
| Topologie | H100, X168 | 8, prolongements pour la topologie algébrique |
| Mesure et intégration | X1, notamment X4 | 10, outils pour 11 |
| Probabilités, Statistique mathématique | X78, X94 et X84, X103 | 11 et option A |
| Combinatoire | Z95, H79 | Transversal, exemples de dénombrement |
| Analyse numérique, Optimisation | H119, X133, X139 | 12 et option B |
| Analyse, complétée par équations différentielles ordinaires ou équations aux dérivées partielles | Z54, xL-RMtT2ga-J8ltklIkg-1 | 9.2, 12.5 et option B selon le cas |
| Informatique, puis spécialité attestée | Z117, H37 | Programmation pour la modélisation ou prolongement théorique |

Pour les matières hors de ces familles, conserver une rubrique précise justifiée par une source et documenter l’extension avant import. Ne pas forcer une correspondance au programme. Les [abréviations H, X, T et Z](../scripts/review/roadmap.py) identifient les cellules. `topic` indique une rubrique, `work_node` une œuvre reconnue sous cette rubrique. Une case vide dans cette dernière colonne indique un rapprochement thématique uniquement. Les cases vides de `old_subject`, `isbn` et `edition_label` représentent NULL.

## Arbitrages du premier lot

| Notices | Décision |
| --- | --- |
| 453, 1693, 3007 | Distinguer analyse complexe, réelle et fonctionnelle selon les chapitres. |
| 1078, 1629 | X4 et X5 relèvent de X1. La mesure et l’intégration structurent Stein et Shakarchi. Rudin traite les deux branches de l’analyse dans la traduction française. |
| 756, 1064, 3089 | H129 correspond au traité linéaire de Lang, deuxième édition de 1971 sans ISBN dans le catalogue. X28 est son traité général de 2002. Risler et Boyer abordent aussi les structures générales. |
| 529, 2412 | Distinguer dénombrement et arithmétique. Le premier sert d’appui transversal. |
| 1030, 1695 | X105 désigne l’œuvre de Bickel et Doksum. Conserver l’ordre du catalogue et l’édition Prentice Hall. Pour Darracq et Rombaldi, conserver l’ISBN numérique 9782807332874. |
| 526 | Réutiliser « Analyse numérique; optimisation » pour les algorithmes d’optimisation de Bonnans et coll. |

L’édition est vérifiée indépendamment de la présence du titre dans le diagramme. Les justifications détaillées figurent aussi dans les guides [321](321_analysis_topology.md), [322](322_algebra.md), [323](323_probability.md) et [324](324_numerical_optimization.md). Le niveau de confiance concerne le classement.

### Effet mesuré dans l’explorateur

Le [modèle de recherche](https://github.com/arm-x64/agregation-bibliography-ie/blob/6adaa7019ec8b4ad77556d0d78abeaba1625221b/client/model.mjs#L29-L43) reconnaît les 13 nouvelles valeurs par au moins un filtre général. Les filtres se recoupent, notamment pour 526 et 1078. Leurs gains ne s’additionnent pas.

| Filtre | Avant | Après |
| --- | ---: | ---: |
| Analyse | 179 | 185 |
| Algèbre | 152 | 155 |
| Probabilités | 62 | 63 |
| Statistiques | 10 | 11 |
| Théorie des nombres | 23 | 24 |
| Analyse numérique | 21 | 22 |
| Optimisation | 8 | 9 |
| Mesure et intégration | 18 | 19 |
| Combinatoire | 4 | 5 |

Géométrie (69), topologie (20) et informatique (66) sont stables. Sur le parcours, 23 livres sur 28 correspondent à au moins un filtre général. Les cinq autres ont un domaine accessible par libellé exact. « Transition L3-M1 » (3097) décrit un niveau. Les libellés EDO et EDP (3207 à 3210) ne déclenchent aucun filtre général dans cette version. Les conserver permet de traiter séparément les synonymes de recherche et les changements bibliographiques.

## Exécution

Depuis la racine sur une restauration du [dump 326](../dump/agregation-enriched-2316-326.dump) vérifiée, appliquer [327](327_study_paths.md) une seule fois. Utiliser psql 17. Le chemin du CSV est relatif au répertoire courant. Le [dump 329](../README.md#restore-the-enriched-catalogue) inclut déjà ces changements.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f sql/data/328_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f sql/data/328_subjects.sql
```

La commande suivante annule le lot 328 et revient à 327. L’exécuter avant toute annulation de 327.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f sql/data/328_subjects_undo.sql
```

L’[implémentation commune](../sql/data/328_subjects.inc) lit le CSV côté client, valide l’en-tête et l’empreinte des valeurs triées par identifiant, puis contrôle les éditions et la présence de sources sous verrou. L’aperçu exécute la même opération puis annule la transaction. L’application exige les huit liens de 327 et les 13 valeurs NULL. L’inverse ne remet à NULL que les 13 valeurs attendues. Un seul conflit annule la transaction entière.

### Reproduire les contrôles

Pour la revue et le test facultatif de recherche, utiliser une copie de l’explorateur dans `../ie` à la révision `6adaa7019ec8b4ad77556d0d78abeaba1625221b`. Le pilote PostgreSQL est indépendant de cette copie. Lui donner un répertoire neuf et un port local 55448 libre.

```bash
python3 -B scripts/review/subjects_328.py ../ie/client/catalogue.json
python3 -B scripts/review/check_subjects_328.py ../ie/client/catalogue.json
bash scripts/bash/restore_328_test.sh /usr/lib/postgresql/17/bin ../test328
node scripts/tests/328_explorer.mjs ../ie/client ../test328/catalogue.json
```

Le [journal](../logs/metadata/328_execution.md) donne les résultats sur PostgreSQL 17.12. Le pilote conserve le cluster arrêté et les rapports hors dépôt. Il compare chaque notice, les empreintes des tables et séquences, le graphe, les refus et la restauration intégrale après annulation.
