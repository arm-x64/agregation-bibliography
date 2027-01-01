# 335 · Sixième lot de classement des domaines

Le [CSV des décisions](../data/review/domaines-335.csv) complète **96 domaines auparavant NULL**, conformément à la [nomenclature 328](328_subjects.md) et à la méthode du [lot 334](334_subjects.md). Aucun livre ajouté, supprimé ou fusionné. Cette migration est indépendante du lot de graphe.

## Périmètre et preuves

La revue des 350 sujets NULL a privilégié les contenus identifiables, non un objectif de quantité. Le [générateur](../scripts/review/subjects_335.py) exige la projection 334 (source `147f269eef4e25d640f1a6f0fab74b226bed07ce`, SHA-256 `0bc8e08269144026429e44183279e74db0f2d8705d6cf510dcaff46cae59f346`) et emploie une liste de décisions par identifiant, pas un classement automatique par mots-clés. Le SQL contrôle l'identité complète de chaque notice et l'existence de sa provenance dans la restauration PostgreSQL.

Sur les 96 décisions, 75 sont accompagnées d'un lien externe de corroboration thématique (éditeur, page auteur, catalogue institutionnel, publication ou libraire identifié), 21 reposent sur le titre suffisamment explicite. Les 75 notices sans ISBN le demeurent. La matière attestée au niveau de l'œuvre ne signifie pas que la manifestation précise est identifiée : aucune métadonnée n'est ajoutée ou corrigée, et les notices de même titre restent distinctes.

- **Titres abrégés et éditions.** 46 Cohen est corroboré par la page auteur qui décrit les deux volumes de *Number Theory* ; seul le domaine commun est ajouté. 53 Cox correspond au titre *Ideals, Varieties, and Algorithms* dans le catalogue Springer ; le crédit d'auteur incomplet et l'orthographe du titre sont inchangés. 2066 Testard est corroboré par la BnF (titre long et année 2012) et par le catalogue universitaire : Analyse, sans corriger le titre abrégé. 206 Knuth reçoit le domaine Algorithmique pour la série, sans déduire un tome.
- **Volumes auparavant opaques.** 1007/1008 FGN, exacts ISBN de Cassini, couvrent respectivement matrices/déterminants/réduction et suites/séries/fonctions réelles. Les tomes 1, 3, 4 et 5 du Précis de mathématiques de Guinin/Aubonnet/Joppin sont corroborés par leurs titres thématiques de la série : algèbre, analyse, analyse, géométrie. Le tome 4 (2444) est précisément vérifié par ISBN et année 1993 dans le catalogue ENSFEA ; pour les autres, la matière du même tome est retenue sans déduire l'édition. 2442 reste NULL. 1915/1916 sont confirmés par la notice parent BnF et le rapport de jury (Algèbre I ; Algèbre II et géométrie).
- **Nouveaux éléments sur des titres différés.** 545 Analystan dispose désormais d'une notice institutionnelle à ISBN concordant (2023 dans cette notice, 2024 chez un libraire) et d'un contenu concordant en Analyse ; l'année reste NULL. 650 Ferrier, ISBN exact et sous-titre attestés chez un libraire, corroborés par un catalogue universitaire d'une édition antérieure. 316/550 Algébrie : notices BnF 2019 et 2022 et contenu Publimath, sans choisir d'édition. Les notices Gozard, Escofier, Cox et Stewart traitant explicitement de Galois sont corroborées par leurs éditeurs au niveau de la matière, pas de l'édition.
- **Analyse et applications.** 528 Bony et 911/3171 Schwartz, mêmes titres mais auteurs différents, sont distingués par les sommaires des références institutionnelles et éditoriales. 592/2634 Courant–Hilbert tome 1 : méthodes de physique mathématique ; 593/2635 tome 2 : EDP, attesté dans le titre complet chez Wiley. 497/2578 Bender–Orszag : asymptotique et perturbations, réédition explicitement de 1978 d'après Springer. 3167 Lucquin–Pironneau : méthodes numériques des EDP, attestées par INRAE.
- **Pluralité explicite.** Aucun domaine unique n'est imposé aux titres énumérant plusieurs matières (1653/1654, 1957/2447, 723, 2458, annales 1878–1882). Les deux articles 232/233, déjà présents dans le catalogue, sont classés d'après les métadonnées éditoriales exactes de 1984, sans changer leur nature ni les assimiler à de nouveaux livres.

## Cas maintenus en attente

Les 254 sujets restant NULL comprennent des ouvrages transversaux de cours ou d'oral dont le titre ne permet pas de choisir une matière dominante (633 *Jardin d'Eiden*, séries Tout-en-un, recueils et annales générales), les volumes FGN non identifiés précisément (dont 1907–1910 : la mention agrégée Algèbre-Analyse ne suffit pas à préciser chaque tome), 1911/1912 *Système D* (numérotation incertaine), 2453 Lehning (discordance d'année déjà signalée), les notices abrégées problématiques 164 (« Real »), 160 (« Sissai »), 420 (« Delmas »), 306 sans auteur, 370 signalée comme doublon, 503 index isolé et 758 ouvrage combiné. Ces exclusions ne sont ni des suppressions ni des refus définitifs.

## Résultat quantifié

| Indicateur | 334 | 335, domaines seuls |
|---|---:|---:|
| Notices | 2 320 | 2 320 |
| Domaine renseigné | 1 970 | 2 066 |
| Domaine NULL | 350 | 254 |
| Liens aux sources | 3 221 | 3 221 |
| Dépendances directes, avant l'autre lot | 66 | 66 |
| Couples accessibles, avant l'autre lot | 153 | 153 |

La couverture thématique passe de 84,9 % à 89,1 %. Le lot retire 27,4 % des valeurs NULL du 334. Les libellés, identifiants et justifications exactes figurent dans le CSV.

## Exécution et vérification

Utiliser PostgreSQL 17 depuis la racine dans une restauration isolée du [334](../dump/agregation-enriched-2320-334.dump). SHA-256 canonique du CSV : `ee3040747c019795cfc06fb7ed07303bd505bdd97adc0590fe6b140294a9e73c`. L'aperçu annule sa transaction ; l'application et l'inverse sont atomiques. L'inverse vérifie les valeurs attendues et ne remet à NULL que les 96 sujets. Un conflit annule le lot entier. Aucun contrôle de la taille du graphe n'est imposé par ces entrées afin de permettre leur combinaison avec l'autre migration 335.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_334 -f sql/data/335_subjects_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_334 -f sql/data/335_subjects.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_334 -f scripts/tests/335_subjects.sql
# Pour annuler uniquement le lot de domaines :
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_334 -f sql/data/335_subjects_undo.sql
```

Le [pilote autonome](../scripts/bash/restore_335_subjects_test.sh) vérifie les 23 empreintes de base, l'aperçu sans écriture durable, les 96 sujets exacts, les 21 empreintes préservées, la comparaison de tous les autres champs des 2 320 notices, l'identité des invariants d'inventaire et de source, le graphe inchangé, quatre refus de changements conflictuels, puis l'annulation et le rejeu intégral. Voir le [journal](../logs/metadata/335_subjects_execution.md). Le dump 335 combiné sera testé et exporté séparément ; ne pas réappliquer cette migration sur ce dump.
