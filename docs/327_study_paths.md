# 327 · De l’algèbre linéaire aux EDO et aux EDP

Après restauration et vérification du [dump 326](../dump/agregation-enriched-2316-326.dump), appliquer cette migration une seule fois. Elle relie les [six éditions du lot 326](326_candidates.md) au graphe existant. Le dump 326 contient encore les 24 liens des étapes 321 à 325. Le [dump 329](catalogue_guide.md#restore-step-329) inclut déjà cette migration.

## Comment lire les huit liens

La flèche va du prérequis vers le livre étudié. Dans [le SQL](../sql/data/327_dependencies.inc), la cible est le premier identifiant. **Essentiel** désigne un savoir nécessaire au passage indiqué. Un cours équivalent suffit. **Recommandé** indique une préparation facultative que le lecteur peut différer jusqu’au chapitre concerné.

| Lecture proposée | Nature | Compétence à vérifier |
| --- | --- | --- |
| 1693 Rombaldi → 3207 Boyce et DiPrima | Essentiel | Dériver un produit pour retrouver le facteur intégrant au § 2.1. |
| 3205 Strang → 3207 Boyce et DiPrima | Recommandé | Calculer un couple propre (§ 6.1) avant les systèmes du § 7.5. Les § 7.2–7.3 rappellent les matrices et les éléments propres. |
| 1693 Rombaldi → 3208 Nagle, Saff et Snider | Essentiel | Dériver une composée pour vérifier la solution implicite d’une équation séparable (§ 2.2), puis un produit au § 2.3. |
| 3206 Lay, Lay et McDonald → 3208 Nagle, Saff et Snider | Recommandé | Passer dans une base propre (§ 5.1–5.3) pour découpler un système du § 9.5. Le § 5.2 utilise déjà l’élimination et les § 9.2–9.3 donnent des rappels. |
| 3207 Boyce et DiPrima → 3209 Farlow | Essentiel | Résoudre les équations en temps et en espace après séparation des variables dans la leçon 5, à partir des § 2.1, 3.1 et 3.3. |
| 3208 Nagle, Saff et Snider → 3210 Strauss | Essentiel | Passer des racines complexes aux solutions réelles d’une EDO du second ordre (§ 4.2–4.3), puis imposer les conditions de Dirichlet chez Strauss (§ 4.1). |
| 3205 Strang → 3210 Strauss | Essentiel | Utiliser le théorème spectral réel (§ 6.4) pour supprimer les termes mixtes par changement orthogonal de coordonnées dans le cas à plusieurs variables (§ 1.6). |
| 1096 Marco et al. → 3210 Strauss | Essentiel | Dériver une composée à plusieurs variables et calculer une intégrale multiple (parties VI et II). Voir le début du chapitre 1 et le § 1.6 de Strauss. |

[Z59 et L5](325_differential_equations.md) relient des disciplines. Le choix du manuel pour chaque compétence est éditorial. Les deux introductions aux EDO sont interchangeables pour les techniques indiquées. Les relier toutes deux à chaque livre d’EDP suggérerait une double exigence. De même, Strang et Lay peuvent se lire indépendamment. Les chapitres initiaux d’EDO restent accessibles sans cours complet d’algèbre linéaire. Les vues de parcours incluent les recommandations dans la profondeur et l’ordre de lecture.

**Exemple de contrôle pour Farlow.** Pour la chaleur sur un intervalle, avec diffusivité égale à 1, poser $u(x,t)=X(x)T(t)$. Retrouver $T'=-\lambda T$ et $X''+\lambda X=0$, puis expliquer pourquoi les extrémités à température nulle sélectionnent des modes sinusoïdaux. Cela mobilise aussi le calcul différentiel et intégral supposé par Farlow. Le lien indirect depuis Rombaldi ne prétend pas couvrir tout ce bagage.

## Éditions et sources consultées le 31 décembre 2026

| Notice et ISBN | Sources et portée |
| --- | --- |
| 3205 · 9780980232776 | [Strang, 5e, 2016, Wellesley-Cambridge Press](https://math.mit.edu/~gs/linearalgebra/ila5/index.html), [sommaire du MIT](https://math.mit.edu/~gs/linearalgebra/ila5/linearalgebra5_TOC.pdf#page=2), § 6.1 et 6.4. |
| 3206 · 9780321982384 | [Lay, Lay et McDonald, Pearson, 5e, 2016](https://math.gmu.edu/syllabi/F18/203-004%20-%20Preston.pdf), [sommaire de cet ISBN](https://www.kriso.lt/linear-algebra-its-applications-5th-edition-db-9780321982384.html?id=SNMKZ37j), chapitre 5. |
| 3207 · 9780470458310 | [Boyce et DiPrima, Wiley, 10e, © 2012](https://ci.nii.ac.jp/ncid/BB14766542), [préface, p. ix](https://studylib.net/doc/29012294/elementary-differential-equations-and-boundary-value----b...), [sommaire](https://www.kinokuniya.co.jp/f/dsg-02-9780470458310). Le calcul est supposé acquis. La familiarité avec les matrices facilite les systèmes. |
| 3208 · 9780321977069 | [Nagle, Saff et Snider, Pearson, 9e américaine, 9 janvier 2017, © 2018](https://www.pearson.com/en-us/subject-catalog/p/fundamentals-of-differential-equations/P200000006302/9780321977069). Le sommaire de cette édition distingue les chapitres 5 et 9. [Exemple de cours sur cet ISBN](https://math.okstate.edu/images/2018_Syllabi/MATH_2233_-_Binegar_B.pdf) avec Calculus II en prérequis. |
| 3209 · 9780486676203 | [Farlow, Dover, 1993](https://studylib.net/doc/28101019/partial-differential-equations-for-scientists-and-engineers), note bibliographique, préface et leçon 5, p. 33. Cette réédition corrige et complète l’original Wiley de 1982. La préface suppose les EDO. |
| 3210 · 9780470054567 | [Walter A. Strauss, Wiley, 2e, 2008](https://studylib.net/doc/25670915/strauss), préface et § 1.6, 4.1. Le calcul à plusieurs variables est central. Les besoins en EDO et en algèbre linéaire se limitent à certaines notions. |
| 1693 · 9782868836816 | [Rombaldi, EDP Sciences, 2004](https://publimath.fr/mcs04004/), dérivation réelle. |
| 1096 · 9782744073502 | [Marco et al., Pearson Éducation, 2009](https://publimath.fr/m1u09009/), parties II et VI. |

## Application et retour au 326

Depuis la racine du dépôt, sur la restauration vérifiée, avec un rôle autorisé à écrire dans `dependency` et à verrouiller les tables consultées.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f sql/data/327_study_paths_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f sql/data/327_study_paths.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f scripts/tests/327_dependency_cycles.sql -f sql/10_validate_database.sql
```

L’aperçu annule la transaction. [L’application](../sql/data/327_apply.inc) contrôle les 2 316 notices par dénombrement, les huit éditions par leurs métadonnées et crédits, les six liens de provenance, les 24 dépendances avec leurs notes et le déclencheur anti-cycle. Elle sérialise les écritures sur les dépendances. Une paire déjà présente provoque l’annulation de la transaction. Le test du graphe attend une restauration propre.

Pour revenir au 326, exécuter la commande suivante avant toute annulation du 326.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_326 -f sql/data/327_study_paths_undo.sql
```

[L’annulation](../sql/data/327_study_paths_undo.sql) exige les huit lignes exactes, notes et types inclus. Elle préserve les autres liens. Une ligne recréée à l’identique est indiscernable de l’originale.

## Vérification reproductible

Utiliser un compte non privilégié, Bash, les outils GNU, PostgreSQL 17, la locale C.utf8, le port local 55447 libre et un chemin de sortie inexistant.

```bash
bash scripts/bash/restore_327_test.sh /usr/lib/postgresql/17/bin ../test327
```

Le [pilote](../scripts/bash/restore_327_test.sh) vérifie le SHA-256 et les 23 empreintes du dump 326. Le [test combiné](../scripts/tests/327_dependency_cycles.sql) vérifie **32 liens directs** (14 essentiels, 18 recommandés), **80 couples accessibles** (68 + 2 + 2 + 3 + 5), une profondeur maximale de 6 et l’absence de cycle. Les 22 empreintes hors dépendances restent stables. Après annulation, les 23 empreintes du 326 sont rétablies. Voir le [journal des essais et des refus attendus](../logs/metadata/327_execution.md). Les derniers essais modifient volontairement des liens dans le cluster privé, conservé à l’arrêt. Ne pas l’exporter.
