# Étape 338 · Des formes différentielles à la topologie algébrique et aux surfaces de Riemann

Ce parcours prolonge [321 (analyse et topologie)](321_analysis_topology.md), [322 (algèbre)](322_algebra.md), [332 (géométries et variétés)](332_study_paths.md) et [335 (analyse complexe)](335_study_paths.md). Il ajoute huit liens, quatre essentiels et quatre recommandations. Le graphe attendu contient **107 dépendances directes** (50 essentielles, 57 recommandées), **267 couples accessibles**, 79 ouvrages reliés, une profondeur maximale de 6 et aucun cycle. Les 99 liens antérieurs sont préservés.

## Parcours et critères de maîtrise

Une dépendance essentielle désigne les compétences requises pour les parties citées, pas la lecture intégrale d'un livre donné. Les acquis antérieurs ou un cours équivalent peuvent le remplacer. Il est notamment possible de travailler les variétés directement chez Lafontaine après le calcul différentiel de Rouvière : Cartan complète ce chemin, sans devenir une lecture obligatoire. La topologie algébrique n'est pas non plus un préalable à toute géométrie hyperbolique.

| Lire d'abord → puis | Nature | Compétence à maîtriser et limite |
| --- | --- | --- |
| 1104 Rouvière → 557 Cartan | Recommandé | Calculer la différentielle d'une fonction de deux variables et vérifier la règle de la chaîne. Les méthodes de calcul différentiel sont reprises dans l'ouvrage de Cartan. |
| 557 Cartan → 2350 Lafontaine | Recommandé | Reconnaître une 1-forme dans des coordonnées euclidiennes, calculer sa dérivée extérieure et distinguer forme fermée et exacte. Ce travail prépare les formes sur les variétés ; Lafontaine introduit lui-même les formes et son préalable de calcul différentiel de 332 ne change pas. |
| 1349 Tisseron → 670 Fulton | Essentiel | Vérifier continuité et compacité dans des exemples, puis distinguer connexité et connexité par arcs. Le cours de topologie de Harvard utilisant l'édition de Fulton de 1995 suppose une connaissance des espaces métriques. Ces notions sous-tendent homotopies et revêtements. |
| 1064 Risler et Boyer → 670 Fulton | Essentiel | Manipuler morphismes et noyaux, calculer un groupe quotient et vérifier un exemple de groupe abélien. Le même cours utilisant Fulton demande les groupes et leurs homomorphismes ; revoir séparément les présentations par générateurs et relations si nécessaire. |
| 557 Cartan → 670 Fulton | Recommandé | Intégrer une 1-forme le long d'un chemin et vérifier si elle est fermée ; cela prépare l'articulation entre intégration et cohomologie de de Rham, notamment les chapitres « Path Integrals » et « De Rham Cohomology and the Jordan Curve Theorem ». Le calcul sur le plan est rappelé dans Fulton. |
| 1481 Audin → 895 Sá Earp et Toubiana | Essentiel | Calculer distances, angles et isométries du plan euclidien. Ces connaissances permettent de comparer les modèles hyperboliques ; l'éditeur de cet ISBN demande explicitement la géométrie euclidienne. |
| 453 Amar et Matheron → 895 Sá Earp et Toubiana | Essentiel | Vérifier l'holomorphie d'une fonction simple et montrer qu'une transformation de Möbius régulière préserve les angles. L'éditeur suppose une familiarité minimale avec les fonctions analytiques ; les sujets plus avancés sont développés dans l'ouvrage. |
| 670 Fulton → 895 Sá Earp et Toubiana | Recommandé | Décrire un exemple de revêtement du cercle, relever un chemin et expliquer le groupe fondamental ; ce travail prépare les revêtements et la classification des surfaces de Riemann. La partie d'introduction à la géométrie hyperbolique peut commencer avant cette lecture. |

**Choix de parcours.** Pour approfondir les formes et les variétés, Rouvière puis éventuellement Cartan, avant les chapitres pertinents de Lafontaine ; le chemin vers Milnor déjà présent en 332 reste indépendant de Fulton. Pour entrer en topologie algébrique, les bases de topologie de Tisseron et de groupes de Risler–Boyer constituent deux compétences complémentaires, puis Fulton permet d'étudier les invariants. Une préparation aux formes de Cartan aide à relier le calcul à l'homologie, sans imposer Lafontaine ou Milnor comme autre préalable. Pour les surfaces de Riemann, partir des bases de géométrie euclidienne d'Audin et d'analyse complexe d'Amar–Matheron, puis étudier au besoin les revêtements chez Fulton. Le chemin optionnel passant par Fulton ne doit pas être interprété comme une liste de douze ouvrages obligatoires avant les premiers chapitres de Sá Earp–Toubiana.

## Diagramme et décisions éditoriales

Le [script de revue](../scripts/review/roadmap_topological_338.py) lit les arcs résolus du [diagramme](../data/drawio/mathematics-roadmap.drawio). X174 relie H100 (topologie générale) à X162 (motivation de la topologie algébrique), et X176 relie H110 (algèbre abstraite) à X162 ; X161 relie X162 à X168 (introduction à la topologie algébrique). Fulton est un choix local pour cette progression, non un titre directement attribué aux cellules. T2 relie H153 (analyse mathématique) à X188 (introduction à la géométrie différentielle), T11 relie X188 à T5 (géométrie différentielle avancée), orientations déjà examinées en 332. Les formes différentielles de Cartan et Lafontaine prolongent cette préparation sans prétendre correspondre à un arc bibliographique exact. Les autres liens sont des sélections éditoriales fondées sur les contenus, notamment de Rham et les revêtements, pas des arcs fictifs. L'application vérifie que chacun des huit couples est absent de la fermeture transitive précédente. Les titres Armstrong 1432, Greenberg–Harper 3116, et Do Carmo 37/1168 restent hors du lot faute d'un témoin d'édition suffisamment identifié. Aucun renseignement imprécis du diagramme ne permet de leur attribuer une édition arbitraire.

## Éditions et sources consultées le 1er janvier 2027

| Notice | Évidence vérifiée |
| --- | --- |
| 1104 | François Rouvière, *Petit guide de calcul différentiel à l'usage de la licence et de l'agrégation*, Cassini, 2015, 4e éd. revue et corrigée, 9782842251864. [Éditeur](https://cassini.fr/94-petit-guide-de-calcul-differentiel-4e-ed.html), [page de l'auteur](https://math.univ-cotedazur.fr/u/frou/PGCD.html). Exercices de calcul différentiel et applications aux courbes/surfaces. |
| 557 | Henri Cartan, *Formes différentielles*, Hermann, 2007, 9782705667177. [Éditeur, année, ISBN et contenu](https://www.editions-hermann.fr/livre/formes-differentielles-henri-cartan), [notice universitaire du nouveau tirage 2007](https://maktabati.univ-usto.dz/pmb_mi/index.php?id=3747&lvl=notice_display). Le texte présente progressivement formes différentielles, calcul des variations et repère mobile. La notice 2610 de 1967 reste distincte. |
| 2350 | Jacques Lafontaine, *Introduction aux variétés différentiables* (titre du catalogue), EDP Sciences, 1996, 2868834558. [Notice universitaire EDP 1996](https://pmb.univ-batna.dz/opac_bcu/index.php?id=32883&lvl=notice_display), [recension Publimath de l'édition 1996](https://publimath.fr/avm97007/), [notice universitaire Grenoble 1996](https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=279&lvl=coll_see). Calcul différentiel dans les espaces euclidiens requis, formes, champs, théorie du degré et cohomologie. Réserves du [lot 332](332_study_paths.md) sur titre et impression grenobloise/EDP Sciences conservées; l'ISBN de la nouvelle édition ne remplace pas celui du catalogue. |
| 1349 | Claude Tisseron, *Notions de topologie : introduction aux espaces fonctionnels*, Hermann, 1997, 9782705660192. [Éditeur](https://www.editions-hermann.fr/livre/notions-de-topologie-claude-tisseron), fondements de topologie générale et exemples d'espaces normés. |
| 1064 | Jean-Jacques Risler, Pascal Boyer, *Algèbre pour la licence 3*, Dunod, 2006, 9782100494989. [Éditeur](https://www.dunod.com/sciences-techniques/algebre-pour-licence-3-groupes-anneaux-corps), [introduction et sommaire de cette édition](https://excerpts.numilog.com/books/9782100494989.pdf). Groupes, morphismes, anneaux, corps. |
| 670 | William Fulton, *Algebraic Topology: A First Course*, Springer, 1995. [Éditeur, préface et sommaire de la première édition](https://link.springer.com/book/10.1007/978-1-4612-4180-5) : calcul dans le plan, intégrales le long de chemins p. 3–16, homologie et de Rham p. 63–93, revêtements p. 153–164, groupe fondamental p. 165–175. [Syllabus de Harvard, Math 131](https://people.math.harvard.edu/~ctm/home/text/class/harvard/131/13/html/syl.html) utilisant précisément Fulton, Springer, 1995, exige la familiarité avec les espaces métriques, groupes, homomorphismes et quotients ; il utilise aussi Stillwell, ce qui ne signifie pas que chaque livre soit requis. Le texte de 1995 est identifié par titre, auteur, éditeur et année ; en l'absence de preuve de la manifestation matérielle dans le catalogue, ISBN et édition NULL conservés. |
| 1481 | Michèle Audin, *Géométrie*, EDP Sciences, 2006, 9782868838834. [Notice universitaire de l'imprimé](https://bib.univ-bba.dz/opac_css/index.php?id=295&lvl=indexint_see), [éditeur, version numérique distincte](https://laboutique.edpsciences.fr/produit/166/9782759801800/geometrie). Le cours traite les géométries affine et euclidienne avant d'aborder projective, courbes et surfaces. Réserves de [332](332_study_paths.md) maintenues. |
| 453 | Éric Amar, Étienne Matheron, *Analyse complexe*, Cassini, 2020, 9782842252670. [Éditeur](https://cassini.fr/38-analyse-complexe.html) : fonctions holomorphes, formule de Cauchy, résidus et représentations conformes. Notice 2994 de 2004 distincte. |
| 895 | Ricardo Sá Earp, Éric Toubiana, *Introduction à la géométrie hyperbolique et aux surfaces de Riemann*, Cassini, 9782842250850. [Éditeur, même ISBN, sommaire et prérequis](https://cassini.fr/42-introduction-a-la-geometrie-hyperbolique-et-aux-surfaces-de-riemann.html), [notice universitaire de la 2e édition, 2009, même ISBN](https://bib.univ-bba.dz/opac_css/index.php?id=648&lvl=coll_see). L'éditeur identifie une 2e édition parue en 2009, avec prérequis de géométrie euclidienne et familiarité minimale avec les fonctions analytiques, puis courbure, revêtements ramifiés et universels, surfaces et classification conforme. Les indications de commercialisation de certains témoins remontent à 2005 ; aucune date/indication d'édition n'est ajoutée à la notice 895 dont les champs sont NULL, et aucun tirage matériel précis n'est déduit. |

Le garde SQL compare titre, auteurs ordonnés, éditeur, année, édition, volume, ISBN et sous-titre des neuf notices et exige une source existante pour chacune. Il refuse toute nouvelle relation déjà accessible dans la fermeture existante. Aucun domaine ou autre métadonnée modifié. Les compétences requises sont des inférences pédagogiques à partir des contenus et préfaces, non une prétention que les auteurs imposent ces livres particuliers. Lorsque les prérequis sont explicitement énoncés (syllabus Fulton, éditeur Sá Earp–Toubiana), cela est indiqué.

## Application et retour arrière

Après restauration du dump 337 vérifié, lancer séparément depuis la racine du dépôt dans une base de test PostgreSQL 17 :

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_337 -f sql/data/338_study_paths_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_337 -f sql/data/338_study_paths.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_337 -f scripts/tests/338_dependency_cycles.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_337 -f sql/10_validate_database.sql
```

La prévisualisation effectue les mêmes opérations dans une transaction qui s'annule à la fin ; les anciennes dépendances doivent correspondre exactement à leurs manifestes, trigger de prévention des cycles actif. L'annulation suivante retire uniquement les huit lignes ajoutées si leurs clés, natures et notes sont intactes. Faire le retour arrière dans l'ordre inverse des modifications ultérieures ; le schéma ne permet pas de distinguer des lignes recréées à l'identique.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_337 -f sql/data/338_study_paths_undo.sql
```

Le [runner isolé](../scripts/bash/restore_338_graph_test.sh) vérifie le SHA-256 du dump 337, les 23 empreintes avant, les 22 empreintes hors dépendance après, les six refus attendus, l'égalité prévisualisation/application, l'annulation/rejeu, la fermeture transitive, les profondeurs, les ordres d'étude et trois refus de cycles. Il conserve son cluster arrêté et les résultats dans le nouveau répertoire de test. Utiliser PostgreSQL 17, port loopback 55514 libre et un chemin nouveau. Le [journal](../logs/metadata/338_graph_execution.md) documente les résultats observés.

```bash
python3 scripts/review/roadmap_topological_338.py
bash scripts/bash/restore_338_graph_test.sh /usr/lib/postgresql/17/bin ../test338-graph
```
