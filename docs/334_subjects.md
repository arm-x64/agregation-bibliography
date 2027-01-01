# 334 · Cinquième lot de classement des domaines

Le [CSV des décisions](../data/review/domaines-334.csv) complète **162 domaines auparavant NULL**, suivant la [nomenclature 328](328_subjects.md) et les lots [332](332_subjects.md), [333](333_subjects.md). Aucun livre ajouté, supprimé ou fusionné. Cette partie de 334 est indépendante de la migration du graphe.

## Périmètre et preuves

La revue des 512 sujets NULL a privilégié la justification thématique individuelle, sans objectif de quantité. Le [générateur](../scripts/review/subjects_334.py) exige la projection 333 (source `1767a3a868e615c3df926646baac00c6ddd0f517`, SHA-256 `f1bef812cfdc7c27a2272389045967a8831c978e7d62cc507fe48f58da1278e7`) et une liste explicite d'identifiants, non un classement automatique par mots-clés. Les 162 décisions ont été revues sur leur titre, sous-titre et volume. Le SQL contrôle l'identité complète de chaque notice et l'existence de sa provenance dans la restauration PostgreSQL.

**31 notices possèdent une corroboration externe thématique**, apportée par l'éditeur, l'auteur, un catalogue institutionnel, un rapport de jury ou une bibliographie scientifique. Elles sont documentées individuellement dans le CSV ; 131 titres/volumes nomment suffisamment clairement leur domaine. Les sources externes ne constituent pas une vérification systématique des éditions. Les 123 notices sélectionnées sans ISBN le demeurent ; même lorsque le titre d'une manifestation est corroboré, aucun ISBN, auteur, sous-titre ou année n'est déduit ou modifié. Les notices similaires restent distinctes quand leur matière est commune, sans présumer une identité d'édition.

- **Volumes auparavant opaques.** Les trois volumes de Gostiaux (2435–2437) sont identifiés par leurs ISBN dans le catalogue IRMA et leurs sous-titres par la librairie universitaire et le rapport du jury : algèbre, topologie/analyse réelle, analyse fonctionnelle/calcul différentiel. Les volumes 1, 3, 4 et 5 de Lehning (2452, 2454–2456) sont corroborés par leurs ISBN et thèmes dans la bibliothèque de Liège et les rapports du jury : topologie, intégration/sommation, analyse en dimension finie, analyse fonctionnelle. Le volume 2 (2453) reste NULL en raison d'une discordance d'année (1986/1987) malgré un ISBN concordant ; aucune année n'est corrigée. Les 768/2780 nomment directement le tome Dérivation, sans attribuer de manifestation à 2453.
- **Titres génériques ou métaphoriques.** 597 Dantzer est précisé par le sous-titre du rapport de jury : Analyse et probabilités. 725 et 726 Hubbard/Hubert sont différenciés : le tome 1 porte sur les méthodes numériques des systèmes, interpolation, signal et géométrie ; le tome 2 sur les équations différentielles et méthodes numériques, selon leurs notices universitaires exactes. 842 *A=B* est classé Combinatoire; calcul formel, appuyé par l'éditeur et la page d'auteur ; 1086 *Generatingfunctionology* est classé Combinatoire; fonctions génératrices avec NIST (ISBN papier) et le sommaire de l'éditeur (autre manifestation numérique, dont l'ISBN n'est pas copié).
- **Thématique corroborée sans déduction de manifestation.** *Percolation* de Bollobás/Riordan (28) et de Grimmett (93), *Convex Functions* de Roberts (141), *Fixed point theorems* de Smart (162), *Control and Nonlinearity* de Coron (356), *Carnet de voyage en Analystan* de Caldero (371) sont des exemples dont la source externe éclaire le sujet. 141 conserve le seul auteur indiqué dans le catalogue malgré un autre crédit dans la source externe. 29 conserve le titre abrégé de Bony ; l'éditeur corrobore la matière.
- **Graphe arithmétique.** 1012 Gozard reçoit Algèbre; théorie de Galois avec l'éditeur, ISBN10 et deuxième édition corroborés. 1067 Samuel et 938 Vergnaud étaient déjà classés en 333 et sont préservés.
- **Granularité prudente.** 975 « Recueil de modèles aléatoires » reste Probabilités, sans supposer la seule théorie des processus. Les titres de compilation, réécriture, calculabilité et programmation nomment explicitement ces disciplines. Les matières appliquées et historiques sont séparées (économétrie, mécanique, traitement du signal, histoire des mathématiques) plutôt que forcées dans une catégorie de leçon d'agrégation.

## 350 sujets restant NULL

Une nouvelle passe doit vérifier les titres ou volumes génériques (séries « Tout-en-un », oraux et annales, volumes sans sous-titres), les titres métaphoriques et les manifestations incertaines. Par exemple : 375/413/866–868/2009–2011 couvrent des programmes transversaux ; 395/397/400/426/427/433 et 3071–3077 présentent des volumes d'oraux insuffisamment précisés. 164 (« Real », seul Stein) reste trop tronqué pour une attribution sûre ; 545 Analystan ne reçoit pas automatiquement le domaine du 371, car la source IREM concerne une version antérieure à l'ISBN 2024. 633 Jardin d'Eiden couvre tout un programme, pas une matière unique. 160, 306, 420, 53, 136, 2066, 370, 503, 653, 758 restent hors du lot pour les difficultés de titres, crédit, doublon signalé, index ou volumes combinés déjà relevées. Ces exclusions ne sont ni des suppressions ni des refus définitifs.

## Résultat quantifié

| Famille principale (une fois par notice) | Ajouts |
|---|---:|
| Algèbre, groupes, ensembles et nombres | 26 |
| Analyse, calcul différentiel et systèmes dynamiques | 44 |
| Géométrie | 5 |
| Topologie | 2 |
| Probabilités | 20 |
| Combinatoire | 4 |
| Informatique | 46 |
| Logique mathématique | 1 |
| Cryptographie | 2 |
| Histoire des mathématiques | 3 |
| Traitement du signal, mécanique, économétrie, contrôle, musique | 9 |
| Total | 162 |

| Indicateur | 333 | 334, domaines seuls |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 1 808 | 1 970 |
| Domaine NULL | 512 | 350 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes, avant l'autre lot | 57 | 57 |
| Couples accessibles, avant l'autre lot | 128 | 128 |

La couverture thématique passe de 77,9 % à 84,9 % ; 31,6 % des NULL du 333 sont renseignés.

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine dans une restauration isolée du [333](../dump/agregation-enriched-2320-333.dump). SHA-256 canonique du CSV : `6645528510b66f29ca37234bd1feb5e1550ff7227f36a4afab4275f8dbfb7946`. L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 162 sujets. Un conflit annule le lot entier. Aucun contrôle de la taille du graphe n'est imposé par ces entrées afin de permettre leur combinaison avec l'autre migration 334.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/data/334_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/data/334_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f scripts/tests/334_subjects.sql
# Pour annuler uniquement le lot de domaines :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/data/334_subjects_undo.sql
```

Le [pilote autonome](../scripts/bash/restore_334_subjects_test.sh) vérifie les 23 empreintes de base, l'aperçu sans écriture durable, les 162 sujets exacts, les 21 empreintes préservées, la comparaison de tous les autres champs des 2 320 notices, l'identité des invariants d'inventaire et de source, le graphe inchangé, quatre refus de changements conflictuels, puis l'annulation et le rejeu intégral. Voir le [journal](../logs/metadata/334_subjects_execution.md). Le dump 334 combiné sera testé et exporté séparément ; ne pas réappliquer cette migration sur ce dump.
