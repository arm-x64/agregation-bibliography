# 333 · Des mathématiques discrètes aux preuves, à la calculabilité et aux algorithmes

Ce lot relie les compétences de raisonnement, de dénombrement, de théorie des graphes et de logique aux applications algorithmiques. Il complète le [checkpoint 332](../dump/agregation-enriched-2320-332.dump), qui comptait 46 liens directs. Les onze nouvelles arêtes ne modifient aucune notice ni aucune citation bibliographique ; le classement des domaines du 333 est une opération distincte.

## Choisir une lecture

Une flèche va du livre préparatoire vers celui qui est étudié. Dans le [manifeste SQL](../sql/data/333_dependencies.inc), la cible précède le prérequis. « Essentiel » désigne la compétence, non l'achat ou la lecture intégrale du manuel. On peut remplacer chaque ouvrage par une connaissance acquise ou un autre manuel couvrant les mêmes notions. Les vues de lecture agrègent aussi les recommandations, même si elles peuvent être ignorées.

| Lecture | Nature | Vérification possible avant le passage |
| --- | --- | --- |
| 734 Jaume → 529 Bories-Longuet et Ramírez Alfonsín | Recommandé | Établir la propriété de symétrie d'une relation définissant un graphe non orienté ; prouver par récurrence qu'un ensemble à $n$ éléments a $2^n$ sous-ensembles. Le livre cible s'adresse déjà aux débutants. |
| 529 Bories-Longuet et Ramírez Alfonsín → 582 Cogis et Robert | Recommandé | Reconnaitre une chaîne, un arbre, un circuit eulérien et vérifier ses degrés avant d'implémenter un parcours de graphe. Les deux livres peuvent servir d'introduction. |
| 529 → 1074 Stanley, volume I | Recommandé | Compter les applications surjectives entre deux ensembles finis par inclusion-exclusion ; retrouver la fonction génératrice d'une suite simple avant les chapitres énumératifs de Stanley. |
| 734 Jaume → 1851 Cori et Lascar, tome 1 | Recommandé | Nier correctement un énoncé $\forall x\,\exists y\,P(x,y)$ ; donner un contre-exemple à une permutation illégitime de quantificateurs. Le tome 1 ne requiert pas de cours préalable de logique. |
| 1851 Cori et Lascar → 1852 Cori et Lascar, tome 2 | Essentiel | Distinguer une formule, une interprétation, une preuve et la satisfaisabilité ; savoir à quoi servent correction et complétude avant les théorèmes d'incomplétude et la théorie des modèles. |
| 734 Jaume → 1848 Sipser | Essentiel | Prouver par récurrence sur la longueur d'un mot une propriété d'un automate et manipuler alphabets, langages, ensembles et fonctions. Le chapitre 0 de Sipser rappelle les fondements. |
| 1851 Cori et Lascar → 1848 Sipser | Recommandé | Revoir la syntaxe et la sémantique du premier ordre avant la décidabilité des théories logiques (§ 6.2) ; les chapitres d'automates et de calculabilité restent accessibles auparavant. |
| 1848 Sipser → 898 Sakarovitch | Recommandé | Construire un automate déterministe reconnaissant les mots binaires ayant un nombre pair de 1 ; effectuer une déterminisation simple et relier automate et expression régulière. Il suffit de travailler le chapitre 1 de Sipser ; Sakarovitch introduit aussi les bases. |
| 734 Jaume → 1550 Cormen et al. | Essentiel | Prouver par récurrence un invariant de boucle de tri par insertion, en séparant initialisation, conservation et terminaison. Le prérequis concerne les preuves de correction, pas la connaissance préalable de tous les algorithmes. |
| 582 Cogis et Robert → 1550 Cormen et al. | Recommandé | Expliquer les notions de distance et de composante connexe, puis tracer un parcours en largeur. Cette préparation concerne la partie VI seulement ; la théorie élémentaire des graphes est rappelée dans l'appendice B. |
| 1550 Cormen et al. → 1106 Shoup | Essentiel | Démontrer une borne asymptotique simple et distinguer coût en opérations arithmétiques et coût en bits ; savoir analyser un algorithme élémentaire avant les algorithmes de nombres et d'algèbre. Shoup construit les mathématiques spécialisées et suppose déjà une pratique de la programmation. |

**Parcours courts.** Pour l'algorithmique, reprendre chez Jaume les récurrences, les définitions inductives et la logique, puis chez Cormen les chapitres 2 à 4 ; le détour par les graphes n'est utile qu'avant leur étude. Pour la calculabilité, commencer chez Jaume, puis Sipser, et réserver Sakarovitch à l'approfondissement des automates. Pour la logique mathématique, Cori et Lascar (tome 1 puis tome 2) constituent un trajet indépendant. Pour la combinatoire, Bories-Longuet et Ramírez Alfonsín servent de premier cours avant Stanley ; le parcours probabilités [323](323_probability.md) reste utilisable à partir de ce même livre.

## Correspondance avec le diagramme

Le [script de revue](../scripts/review/roadmap_discrete_333.py) lit le [diagramme Draw.io d'origine](../data/drawio/mathematics-roadmap.drawio) et affiche ses arcs résolus associés à la logique, à la combinatoire et à l'informatique.

- H84 relie Z72 (raisonnement, ensembles et mathématiques discrètes) à H79 (introduction à la combinatoire) : Jaume puis Bories-Longuet et Ramírez Alfonsín est une réalisation éditoriale locale.
- H45 relie H29 (logique mathématique et théorie des modèles) à H37 (théorie du calcul). Sipser est bien représenté par H38 ; la préface et le programme des chapitres ne justifient pas de rendre un cours entier de logique obligatoire avant les premiers automates.
- H79, H29 et H37 dans les notes identifient les familles thématiques et non des arcs précis ; les autres liaisons (dont celles de l'algorithmique) sont pédagogiques et locales.
- Z122, H28 et H36 concernant respectivement programmation, ensembles axiomatiques et théorie des modèles restent à examiner. La connaissance d'un seul langage de programmation ne remplace ni les définitions ni les preuves. Les notices sans édition (par exemple Cormen 2632, Hopcroft–Motwani–Ullman 1838, et Sakarovitch 1839 sans ISBN) ne reçoivent pas implicitement les liens du volume retenu.

## Éditions et compétences vérifiées le 1er janvier 2027

| ID | Édition retenue et source |
| ---: | --- |
| 734 | Mathieu Jaume, *Éléments de mathématiques discrètes*, Ellipses, 2016, 9782340014800. [Éditeur](https://www.editions-ellipses.fr/fr/accueil/5641-elements-de-mathematiques-discretes-cours-exercices-resolus-implementations-avec-les-langages-python-et-ocaml-9782340014800.html) : ensembles, relations, fonctions, ordres, définitions inductives, langages, automates et logique, avec exemples exécutables en Python et OCaml. |
| 529 | Bories-Longuet et Ramírez Alfonsín, *Graphes et combinatoire*, Ellipses, 2015, 9782340005402. [Éditeur](https://www.editions-ellipses.fr/fr/accueil/1734-graphes-et-combinatoire-cours-avec-210-exercices-corriges-9782340005402.html) : partie I consacrée aux graphes (arbres, connexité et graphes eulériens entre autres), partie II au dénombrement et aux fonctions génératrices. Il suffit d'un vocabulaire élémentaire et d'aptitudes au raisonnement. |
| 582 | Olivier Cogis et Claudine Robert, *Au-delà des ponts de Königsberg. Théorie des graphes*, Vuibert, 2003, 9782711753215. [Notice universitaire CREM](https://bibliotheque.crem.be/opac_css/index.php?id=92&lvl=indexint_see&main=0) et [ressource Inria](https://wiki.inria.fr/sciencinfolycee/Th%C3%A9orie_des_graphes%2C_au-del%C3%A0_des_ponts_de_K%C3%B6nigsberg) : problèmes, mathématiques discrètes et algorithmes ; pas de préalable spécialisé affirmé. |
| 1074 | Richard P. Stanley, *Enumerative Combinatorics*, volume I, Wadsworth & Brooks, 1986, 9780534065461. [CIRM](https://bibli.cirm-math.fr/Record.htm?idlist=53&record=19296106124910143889), [cours de Columbia de 2002](https://www.math.columbia.edu/~bayer/S02/combinatorics/index.phtml) : l'ISBN-10 correspondant désigne bien le premier tirage de 1986 ; la [réédition numérique Springer de la première édition](https://link.springer.com/book/10.1007/978-1-4615-9763-6) donne notamment les méthodes de crible et les fonctions génératrices rationnelles. Les ISBN des éditions récentes ne sont pas attribués à cette notice. |
| 1851 | René Cori et Daniel Lascar, *Logique mathématique : cours et exercices corrigés*, Dunod, tome 1, 2003, 9782100054527. [Catalogue universitaire ESTIN](https://biblio.estin.dz/index.php?id=367&lvl=notice_display) ; [éditeur, réédition distincte](https://www.dunod.com/sciences-techniques/logique-mathematique-calcul-propositionnel-algebre-boole-calcul-predicats) : calcul propositionnel, algèbres de Boole, prédicats et complétude. |
| 1852 | René Cori et Daniel Lascar, même série, Dunod, tome 2, 2020, 9782100807703. [Éditeur, ISBN exact](https://www.dunod.com/sciences-techniques/logique-mathematique-t-2-fonctions-recursives-theoreme-godel-theorie-ensembles), [notice universitaire](https://biblio.estin.dz/index.php?id=156&lvl=notice_display) : récursivité, formalisation de l'arithmétique, Gödel, théorie des ensembles et modèles. Les deux tomes sont distincts et les années du catalogue restent inchangées. |
| 1848 | Michael Sipser, *Introduction to the Theory of Computation*, Cengage Learning, 3e éd., ©2013, ISBN du catalogue NULL. [Auteur](https://math.mit.edu/~sipser/book) : parution en juillet 2012 ; [éditeur](https://www.cengage.com/c/introduction-to-the-theory-of-computation-3e-sipser/9781133187790), ©2013 ; [MIT, table de lectures du cours 2020](https://ocw.mit.edu/courses/18-404j-theory-of-computation-fall-2020/pages/readings/), notamment chap. 1 et § 6.2. Le [cours de théorie du calcul à UC Davis](https://web.cs.ucdavis.edu/~rogaway/classes/120/spring13/info.html) en 2013, utilisant la 3e édition, exige les compétences mathématiques d'un cours discret, et le [syllabus de l'UPC](https://www.cs.upc.edu/tc/en/course-info/syllabus_and_references.html) utilisant Sipser 2013 précise preuves et récurrence. L'édition textuelle est identifiée, mais la manifestation exacte et son ISBN physique restent inconnus : aucun ISBN externe n'est ajouté. |
| 898 | Jacques Sakarovitch, *Éléments de théorie des automates*, Vuibert, 2003, 9782711748075. [Catalogue universitaire de Chlef](https://bu.univ-chlef.dz/index.php/index.php?id=3663&lvl=notice_display&main=) : premier chapitre élémentaire, puis automates à multiplicité et transducteurs. La lecture de Sipser est donc une préparation possible, et non une condition nécessaire. |
| 1550 | Cormen, Leiserson, Rivest et Stein, *Algorithmique*, Dunod, 3e éd., 2010, 9782100545261. [BnF](https://catalogue.bnf.fr/ark:/12148/cb42363501z) et [éditeur](https://www.hachette.fr/livre/algorithmique-3eme-edition-cours-avec-957-exercices-et-158-problemes-9782100545261/). La préface de [l'édition originale anglaise 2009, hébergée par McGill](https://www.cs.mcgill.ca/~akroit/math/compsci/Cormen%20Introduction%20to%20Algorithms.pdf#page=16) suppose les méthodes de preuve, notamment par récurrence ; la partie VI approfondit les algorithmes de graphes. La traduction française n'est pas assimilée à la manifestation anglaise. |
| 1106 | Victor Shoup, *A Computational Introduction to Number Theory and Algebra*, Cambridge University Press, 2e éd., 2008, 9780521516440. [Préface et sommaire de l'édition portant cet ISBN](https://assets.cambridge.org/97805215/16440/frontmatter/9780521516440_frontmatter.pdf#page=10) : programmation et analyse de base des algorithmes préalables, connaissances mathématiques spécialisées dispensées progressivement dans le texte. |

Les dix notices retenues sont contrôlées dans la restauration 332, avec les titres, auteurs, éditeurs, années, volumes, éditions, ISBN (y compris les champs NULL) et la provenance existante. Les sources pédagogiques supplémentaires justifient uniquement les arêtes. Les métadonnées originales restent intactes.

## Exécuter ou annuler

Depuis la racine, sur une restauration du dump 332, ou après la migration des domaines du 333 (qui ne change aucune identité bibliographique), avec PostgreSQL 17 :

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f sql/data/333_study_paths_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f sql/data/333_study_paths.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f scripts/tests/333_dependency_cycles.sql
```

L'aperçu utilise le même corps SQL et annule sa transaction. L'[application](../sql/data/333_apply.inc) contrôle les 46 décisions précédentes, les dix identités bibliographiques, les nombres de notices et de liens sources et le déclencheur anticycle. Elle ne dépend pas de la valeur des domaines, pour permettre la migration conjointe. Après publication de l'archive 333, ne pas réappliquer les arêtes.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_332 -f sql/data/333_study_paths_undo.sql
```

L'[inverse](../sql/data/333_undo.inc) supprime les onze arêtes strictement identiques au manifeste. Une arête manquante ou éditée annule la transaction entière.

## Reproduire les tests

```bash
bash scripts/bash/restore_333_graph_test.sh /usr/lib/postgresql/17/bin ../test333-graph
```

Le [pilote](../scripts/bash/restore_333_graph_test.sh), à exécuter avec Bash, outils GNU, locale C.utf8 et port 55464 libre dans un répertoire neuf, vérifie le SHA-256 du dump 332 et ses 23 empreintes avant les opérations. Sur PostgreSQL 17.12 il confirme **57 arêtes (29 essentielles, 28 recommandées), 128 couples accessibles, profondeur maximale 6, 48 ouvrages reliés, aucun cycle**. Il vérifie l'ordre de lecture, le nouveau chemin jusque dans la branche probabilités existante, deux insertions et une modification cycliques refusées, les six refus attendus (note antérieure modifiée, ISBN modifié, annulation prématurée, application répétée, note nouvelle modifiée et arête nouvelle absente), l'identité des 22 empreintes hors graphe et l'identité intégrale des 23 empreintes après aperçu, annulation et rejeu. Voir le [journal](../logs/metadata/333_graph_execution.md).
