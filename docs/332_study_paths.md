# 332 · De l’algèbre linéaire aux géométries affine, projective et différentielle

Ce lot complète le graphe du [checkpoint 331](../dump/agregation-enriched-2320-331.dump) : huit liens nouveaux, sans ajouter d’ouvrage ni changer ses métadonnées. Le graphe précédent comptait 38 liens directs, dont une branche importante d’analyse et d’EDO/EDP, mais aucune branche de géométrie explicitement construite. Le classement documentaire du 332 est une opération distincte.

## Choisir une lecture

Une flèche va du livre préparatoire vers celui qui est étudié. Dans le [manifeste SQL](../sql/data/332_dependencies.inc), la cible est placée avant le prérequis. « Essentiel » porte sur la compétence, non sur l'achat ou la lecture intégrale du manuel ; un autre livre ou une connaissance acquise peut le remplacer. Ces choix sont éditoriaux, même lorsque des prérequis sont attestés par une préface ou un cours. Les vues de lecture comptent également les recommandations.

| Lecture | Nature | Vérification possible avant le passage |
| --- | --- | --- |
| 671 Gabriel → 1481 Audin | Essentiel | Calculer la matrice d'une application linéaire dans deux bases et son noyau, avant les problèmes d'incidence affine et de changements de repère (chapitres 1–5). |
| 1481 Audin → 738 Kloeckner | Essentiel | Dans un plan affine, déterminer l'intersection de deux droites par un calcul de rang ou de barycentres. La préface suppose cette géométrie élémentaire et le vocabulaire des actions de groupes ; revoir séparément transitivité et stabilisateur si nécessaire. |
| 671 Gabriel → 833 Oprea | Essentiel | Dans une base orthonormée, diagonaliser une matrice réelle symétrique de taille 2 pour préparer la compréhension de l'opérateur de forme sur un plan tangent. |
| 1104 Rouvière → 833 Oprea | Essentiel | Calculer les deux vecteurs dérivés d'une surface paramétrée, vérifier qu'ils sont indépendants et obtenir un vecteur normal par produit vectoriel. |
| 1096 Marco et al. → 1104 Rouvière | Recommandé | Appliquer les théorèmes d'inversion locale et des fonctions implicites sur un exemple élémentaire (partie VI) avant les exercices de géométrie différentielle ; Rouvière rappelle également les outils. |
| 1104 Rouvière → 2350 Lafontaine | Essentiel | Pour le niveau régulier $x^2+y^2+z^2=1$, faire apparaître une carte locale par fonctions implicites et calculer le plan tangent. |
| 2350 Lafontaine → 3115 Milnor | Recommandé | Décrire la sphère comme variété lisse et établir $T_pS^2=p^\perp$ ; revoir les champs de vecteurs avant le traitement plus condensé chez Milnor, qui redéfinit ces objets au début. |
| 1349 Tisseron → 3115 Milnor | Essentiel | Justifier la compacité de la sphère, comprendre la notion de voisinage relatif et distinguer homéomorphisme et difféomorphisme avant les passages topologiques. |

**Parcours courts.** Pour la géométrie affine/projective : Gabriel (matrices et géométrie élémentaire), puis Audin (chapitres 1–5), puis Kloeckner. Pour les courbes et surfaces : Gabriel et Rouvière fournissent des compétences complémentaires avant Oprea. Pour les variétés lisses, on peut passer directement du calcul différentiel de Rouvière à Lafontaine, sans devoir lire le cours de courbes et surfaces d'Oprea. Lafontaine est un complément facultatif à Milnor, non un cours obligatoire de géométrie riemannienne. Pour les EDO/EDP, les parcours [327](327_study_paths.md) et [330](330_study_paths.md) restent indépendants.

## Correspondance avec le diagramme

Le [script de revue](../scripts/review/roadmap_geometry_332.py) lit le [diagramme Draw.io d'origine](../data/drawio/mathematics-roadmap.drawio) et affiche ses arcs résolus associés à la géométrie. Les repères H, X et T sont les préfixes définis dans [roadmap.py](../scripts/review/roadmap.py). H85, X188, T5 et X168 désignent des familles thématiques ; T2 est l'arc analyse → géométrie différentielle. Les autres liens sont des rapprochements pédagogiques locaux, pas des arcs bibliographiques du diagramme.

- H98 conduit des notions de raisonnement à H85, géométries euclidiennes et non euclidiennes. Gabriel, Audin et Kloeckner sont des choix dans le catalogue local, non des titres directement attribués aux cellules.
- T2 relie l'analyse mathématique H153 à la géométrie différentielle des courbes et des surfaces X188. Les parcours 1096 → 1104 et 1104 → 833 permettent d'en travailler les compétences.
- T11 relie X188 aux développements de niveau plus avancé T5. On le conserve comme orientation possible, sans déclarer que la lecture d'un manuel de courbes/surfaces est nécessaire au livre de Lafontaine.
- W106 (géométrie différentielle → optimisation) reste sans nouvelle arête : l'optimisation introductive ne requiert pas en général de géométrie des surfaces. X187 (algèbre abstraite → motivation de la géométrie algébrique) est une autre branche à étudier après vérification des éditions. Les notices Cox–Little–O'Shea 53 et 2177 ne spécifient pas d'édition. Les notices Do Carmo 37 et 1168 n'ont ni année ni ISBN ; aucune édition n'a été choisie implicitement pour elles.

## Éditions et compétences vérifiées le 1er janvier 2027

| ID | Édition retenue et source |
| ---: | --- |
| 671 | Pierre Gabriel, *Matrices, géométrie, algèbre linéaire*, Cassini, 2001, 9782842250188. [Éditeur](https://cassini.fr/17-matrices-geometrie-algebre-lineaire.html) et [Publimath](https://publimath.fr/avm01052/) : le traité associe calcul matriciel, géométrie élémentaire et algèbre linéaire. |
| 1481 | Michèle Audin, *Géométrie*, EDP Sciences, 2006, 9782868838834. [Catalogue universitaire, imprimé](https://bib.univ-bba.dz/opac_css/index.php?id=295&lvl=indexint_see) ; [éditeur, version numérique distincte](https://laboutique.edpsciences.fr/produit/166/9782759801800/geometrie). Le programme du livre part de l'algèbre linéaire pour les géométries affine, euclidienne, projective, avant les courbes et surfaces. L'ISBN numérique n'est pas attribué à cette notice imprimée. |
| 738 | Benoît Kloeckner, *Un bref aperçu de la géométrie projective*, Calvage & Mounet, 2012, 9782916352206. [Fiche de l'éditeur de 2012](https://webusers.imj-prg.fr/~rached.mneimne/CM/IMG/pdf/kloeckner-2012-press.pdf#page=1), et préface de [la version 2009 de l'auteur](https://perso.math.u-pem.fr/kloeckner.benoit/cours/Livre-geoproj2009.pdf#page=7), dont l'extrait indexé identifie les notions affines, linéaires et de groupes supposées acquises. La version d'auteur et l'imprimé ne sont pas assimilés matériellement. |
| 833 | John Oprea, *Differential Geometry and Its Applications*, Prentice Hall, 1re édition, 1997, 9780133407389. Le [cours Math 563, Boston University, 2001](https://math.bu.edu/people/kimura/Fall01/563/first_day.pdf#page=1) désigne exactement cette édition par ISBN-10 0133407381 et exige calcul multivariable et algèbre linéaire élémentaire. Le [syllabus Math 5378, Université du Minnesota, 2002](https://www-users.cse.umn.edu/~voronov/5378/syllabus.html) confirme le contenu relatif aux courbes, surfaces, courbures et géodésiques dans l'édition de 1997. |
| 1096 | Marco et al., *Mathématiques L3. Analyse*, Pearson, 2009, 9782744073502. [Publimath](https://publimath.fr/m1u09009/), partie VI : différentielles, théorèmes des fonctions implicites, d'inversion locale et du rang, sous-variétés. |
| 1104 | François Rouvière, *Petit guide de calcul différentiel à l'usage de la licence et de l'agrégation*, Cassini, 4e éd., 2015, 9782842251864. [Éditeur](https://cassini.fr/94-petit-guide-de-calcul-differentiel-4e-ed.html) : exercices en plusieurs variables, liens avec les courbes et les surfaces ; [page de l'auteur](https://math.univ-cotedazur.fr/u/frou/PGCD.html). |
| 2350 | Jacques Lafontaine, *Introduction aux variétés différentiables* (titre du catalogue), EDP Sciences, 1996, 2868834558. [Notice ISBN de l'imprimé](https://www.ammareal.fr/livre/1004987-introduction-aux-varietes-differentielles) et [présentation de la première édition de Grenoble 1996](https://lib.lagh-univ.dz/pmb/opac_css/index.php?id=279&lvl=coll_see), qui donne comme prérequis le calcul différentiel euclidien. La [nouvelle édition chez UGA](https://www.uga-editions.com/menu-principal/thematiques/sciences-technologies-sante/evolution-des-idees-scientifiques/introduction-aux-varietes-differentielles-240119.kjsp?RH=1494579618295) confirme les notions de variété, espace tangent et champ de vecteurs. Le titre usuel « différentielles » et le partage historique entre Grenoble et EDP n'imposent aucune correction de notice ici. |
| 3115 | John W. Milnor, *Topology from the Differentiable Viewpoint*, Princeton, réimpression revue, 1997, 9780691048338. [Éditeur](https://press.princeton.edu/books/paperback/9780691048338/topology-from-the-differentiable-viewpoint), [préface de l'édition originale 1965 (Université d'Édimbourg)](https://www.maths.ed.ac.uk/~v1ranick/papers/milnortop.pdf#page=6) : le texte suppose la topologie générale et l'analyse réelle, mais introduit les variétés lisses et leurs espaces tangents. La préface citée est celle du texte original et non une inspection de l'imprimé 1997. |
| 1349 | Claude Tisseron, *Notions de topologie : introduction aux espaces fonctionnels*, Hermann, 1997, 9782705660192. [Éditeur](https://www.editions-hermann.fr/livre/notions-de-topologie-claude-tisseron), fondements de topologie générale illustrés avec des espaces normés. |

Les neuf identifiants sont vérifiés dans la restauration 331, ainsi que leurs titres exacts, leurs auteurs, leurs éditeurs, années, éditions, ISBN (y compris les champs NULL) et la présence de liens vers leurs sources. Les titres non sélectionnés ne sont pas modifiés. Les sources pédagogiques supplémentaires documentent les choix d'arêtes, pas de nouvelles citations de catalogue.

## Exécuter ou annuler

Depuis la racine, sur une restauration du dump 331, ou après la migration des domaines du 332 (qui ne change pas les identités), avec PostgreSQL 17 et les chemins de psql :

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f sql/data/332_study_paths_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f sql/data/332_study_paths.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f scripts/tests/332_dependency_cycles.sql
```

L'aperçu utilise le même corps SQL et annule sa transaction. L'[application](../sql/data/332_apply.inc) contrôle les 38 décisions précédentes, les neuf éditions, les nombres de notices et de liens sources et le déclencheur anticyle. Elle ne dépend pas de la valeur des domaines, pour permettre la migration conjointe. Le nouvel export 332, après sa publication, contiendra déjà ces liens : ne pas les réappliquer.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_331 -f sql/data/332_study_paths_undo.sql
```

L'[inverse](../sql/data/332_undo.inc) supprime seulement les huit arêtes identiques à leur manifeste. Une arête manquante ou éditée annule la transaction entière. Une arête recréée strictement à l'identique reste indiscernable.

## Reproduire les tests

```bash
bash scripts/bash/restore_332_graph_test.sh /usr/lib/postgresql/17/bin ../test332-graph
```

Le [pilote](../scripts/bash/restore_332_graph_test.sh), à exécuter avec Bash, outils GNU, locale C.utf8 et port 55454 libre dans un répertoire neuf, vérifie le SHA-256 du dump 331 et ses 23 empreintes avant les opérations. Sur PostgreSQL 17.12, il confirme l'apparition de **46 arêtes (25 essentielles, 21 recommandées), 104 couples accessibles, profondeur maximale 6, 39 ouvrages reliés, aucun cycle**. Il vérifie l'ordre de lecture, deux insertions cycliques et une modification cyclique refusées, les six refus attendus (note antérieure modifiée, ISBN modifié, annulation prématurée, application répétée, note nouvelle modifiée et arête nouvelle absente), l'identité des 22 empreintes hors graphe et l'identité intégrale des 23 empreintes après aperçu, annulation et rejeu. Voir le [journal](../logs/metadata/332_graph_execution.md).
