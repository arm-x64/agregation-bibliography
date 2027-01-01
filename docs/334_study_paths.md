# Étape 334 · De l’arithmétique aux corps, à la théorie de Galois et à la cryptographie

Ce parcours prolonge [l'algèbre et l'arithmétique de l'étape 322](322_algebra.md) et [l'algorithmique de l'étape 333](333_study_paths.md). Il ajoute neuf liens, dont trois essentiels et six recommandés. Le graphe attendu contient **66 dépendances directes** (32 essentielles, 34 recommandées), **153 couples accessibles**, 54 ouvrages reliés, profondeur maximale 6 et aucun cycle. Les 57 liens antérieurs restent intacts.

## Parcours et critères de maîtrise

Un lien essentiel porte sur une compétence nécessaire à une partie identifiée de l'ouvrage cible, et non sur la lecture intégrale du livre proposé. Un ouvrage équivalent ou les acquis déjà maîtrisés peuvent le remplacer. Les recommandations ne deviennent pas des exigences : en particulier il n'est pas nécessaire de lire à la fois Bordellès, Bailly-Maître, Shoup et Zémor pour commencer la cryptographie. Les liens ne sont pas un ordre obligatoire de lecture de tous les livres de l'explorateur.

| Lire d'abord → puis | Nature | Compétence à maîtriser et limite |
| --- | --- | --- |
| 1064 Risler et Boyer → 1012 Gozard | Recommandé | Calculer dans un anneau quotient et décider si un polynôme quadratique est irréductible sur un corps donné. Gozard présente lui-même des notions d'algèbre. |
| 1012 Gozard → 1067 Samuel | Essentiel | Déterminer le groupe de Galois de Q(√2,√3)/Q et relier ses sous-groupes aux corps intermédiaires. Le chapitre final de Samuel sur les extensions galoisiennes mobilise cette théorie, alors que les premiers chapitres sont accessibles avant celle-ci. |
| 1067 Samuel → 3157 Cohen | Essentiel | Identifier des entiers algébriques, calculer une norme et expliquer le rôle des idéaux et de leurs classes. Compétences requises pour les algorithmes sur les corps de nombres de Cohen (chapitres 4–6), non pour commencer le chapitre 1. |
| 1106 Shoup → 3157 Cohen | Recommandé | Justifier un calcul polynomial modulo un irréductible, distinguer opérations de corps et coût en bits ; préparation des chapitres 1–3 de Cohen, qui développe lui-même ses algorithmes. |
| 2412 Bordellès → 1106 Shoup | Recommandé | Avec deux entiers modestes, retrouver le PGCD et vérifier une identité de Bézout ; expliquer quand une classe a un inverse. Shoup construit ces notions dans son texte. |
| 2412 Bordellès → 486 Bailly-Maître | Recommandé | Vérifier une congruence, le théorème chinois et une identité de Bézout pour des entiers simples. Bailly-Maître introduit les bases, accessibles dès le premier cycle. |
| 486 Bailly-Maître → 1535 Zémor | Recommandé | Expliquer la différence entre groupe des unités, anneau et corps fini ; maîtriser les exemples simples avant les applications de Zémor, qui comporte ses propres rappels. |
| 486 Bailly-Maître → 938 Vergnaud | Essentiel | Distinguer une classe inversible d'un élément quelconque de Z/nZ et appliquer les propriétés de groupes finis : le bagage attendu comporte des notions d'arithmétique de niveau L3. Les rappels de Vergnaud ou une formation équivalente peuvent suffire. |
| 1106 Shoup → 938 Vergnaud | Recommandé | Justifier un algorithme sur de petits entiers et estimer son coût en bits. Complément calculatoire, non lecture imposée ; un lecteur issu de l'informatique peut déjà avoir ces acquis. |

Le parcours algébrique part de Bordellès (2412) vers Risler–Boyer (1064), puis Gozard (1012) et Samuel (1067) ; Cohen (3157) en est un prolongement algorithmique. Le parcours calculatoire part des bases de preuves de Jaume (734) et de l'analyse algorithmique chez Cormen et al. (1550), déjà reliés à Shoup (1106) par 333. Les deux itinéraires convergent chez Cohen et, via les recommandations arithmétiques, chez Vergnaud. La cryptographie est ici abordée comme application mathématique et algorithmique et apprentissage des concepts, non comme guide de déploiement de protocoles.

## Correspondance avec le diagramme

Le [script de revue](../scripts/review/roadmap_arithmetic_334.py) lit les véritables arcs du [diagramme](../data/drawio/mathematics-roadmap.drawio). H115 relie l'introduction à la théorie des nombres H70 à l'algèbre abstraite H110 ; X76 relie l'algèbre abstraite avancée X24 à la théorie algébrique des nombres X73. Ces arcs existaient déjà et justifiaient les sélections thématiques en 322. H99 relie les bases de raisonnement Z72 à H70 ; aucun nouveau lien de livre n'est inféré de cet arc dans ce lot. Les étiquettes H110, X76 et X73 des nouvelles notes désignent le thème ou son prolongement ; elles n'affirment pas que Gozard, Samuel ou Cohen soient des nœuds exacts du diagramme. Les six relations arithmétiques, algorithmiques et cryptographiques restantes sont des sélections éditoriales et ne correspondent pas à des arcs Draw.io. Aucune édition absente n'est inventée.

## Éditions et sources consultées le 1er janvier 2027

| Notice | Évidence vérifiée |
| --- | --- |
| 2412 | Olivier Bordellès, *Thèmes d’arithmétique*, Ellipses, 2006, 9782729827144. [Éditeur](https://www.editions-ellipses.fr/fr/accueil/1731-themes-d-arithmetiques-avec-plus-de-85-exercices-corriges-9782729827144.html), [revue bibliographique Publimath](https://publimath.fr/m1u06003/). Le chapitre 2 sur les outils arithmétiques figurait dans la revue 322. |
| 1064 | Jean-Jacques Risler, Pascal Boyer, *Algèbre pour la licence 3*, Dunod, 2006, 9782100494989. [Éditeur](https://www.dunod.com/sciences-techniques/algebre-pour-licence-3-groupes-anneaux-corps), [introduction et sommaire de l'édition](https://excerpts.numilog.com/books/9782100494989.pdf). |
| 1012 | Ivan Gozard, *Théorie de Galois*, Ellipses, 2009, 2e éd., ISBN10 2729842772. [Éditeur, ISBN13 équivalent 9782729842772](https://www.editions-ellipses.fr/fr/accueil/4897-theorie-de-galois-niveau-l3-m1-2e-edition-9782729842772.html), [catalogue universitaire et sommaire de l'édition 2009](https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=1699&lvl=author_see). L'éditeur présente l'ouvrage comme accessible dès le premier cycle ; le sommaire atteste les extensions normales et séparables. Aucune transformation de l'ISBN10 stocké. |
| 1067 | Pierre Samuel, *Théorie algébrique des nombres*, Hermann, 1971, 2e éd., 9782705655891. [Catalogue universitaire de l'édition revue et corrigée de 1971](https://maktabati.univ-usto.dz/pmb_mi/index.php?id=4737&lvl=author_see), [éditeur, sommaire et même ISBN, impression datée 1997](https://www.editions-hermann.fr/livre/theorie-algebrique-des-nombres-pierre-samuel). Le sommaire de l'édition 1971 confirme les idéaux, les entiers algébriques et les extensions galoisiennes. Pas de conclusion sur le tirage matériel à partir de la réimpression : date, ISBN et édition du catalogue inchangés. |
| 1106 | Victor Shoup, *A Computational Introduction to Number Theory and Algebra*, Cambridge University Press, 2008, 2e éd., 9780521516440. [Préface et sommaire de l'édition identifiée](https://assets.cambridge.org/97805215/16440/frontmatter/9780521516440_frontmatter.pdf#page=10). Le lecteur connaît les bases de programmation et d'analyse du coût algorithmique, mais l'ouvrage développe les mathématiques spécialisées. |
| 3157 | Henri Cohen, *A Course in Computational Algebraic Number Theory*, Springer, 1993, 1re éd., 9783540556404. [Éditeur et sommaire](https://link.springer.com/book/10.1007/978-3-662-02945-9). Les chapitres 1–3 portent sur les algorithmes de nombres, d'algèbre linéaire et de polynômes ; les chapitres 4–6 couvrent les corps de nombres, dont les corps quadratiques. L'éditeur identifie précisément le relié de 1993, distinct des versions 2010 et numérique 2013. |
| 486 | Gilles Bailly-Maître, *Arithmétique et cryptologie*, Ellipses, 2012, 9782729874889. [Éditeur](https://www.editions-ellipses.fr/fr/accueil/941-arithmetique-et-cryptologie-9782729874889.html), [catalogue universitaire et contenu](https://maktabati.univ-usto.dz/pmb_centrale/index.php?id=13288&lvl=author_see). L'ouvrage enseigne lui-même l'algèbre et l'arithmétique ; ne pas assimiler à 963, l'édition 2021 numérique. |
| 1535 | Gilles Zémor, *Cours de cryptographie*, Cassini, 2000, 9782842250201. [Catalogue universitaire de Chlef](https://bu.univ-chlef.dz/index.php?id=136899&lvl=author_see), [notice et thèmes de la bibliothèque mathématique du CIRM](https://bibli.cirm-math.fr/ListRecord.htm?lang=EN&list=link&xRecord=19246636280910648180). La notice universitaire atteste que les outils de théorie des nombres sont présentés avant les applications ; le CIRM répertorie notamment congruences, corps finis et complexité. |
| 938 | Damien Vergnaud, *Exercices et problèmes de cryptographie*, Dunod, 2018, 3e éd., 9782100784615. [Notice universitaire exacte, sommaire et bagage requis](https://catalogue1.biblio.enp.edu.dz/index.php?id=40729&lvl=notice_display), [bibliographie de l'auteur au LIP6](https://www.lip6.fr/actualite/personnes-fiche.php?nom=Vergnaud). L'auteur a publié une 4e édition en 2023 ; elle n'est pas la manifestation retenue. La notice 997 porte un autre ISBN, conservée séparément. |

Le garde SQL compare chaque identité (titre, auteurs ordonnés, éditeur, année, édition, volume, ISBN et titre secondaire) et exige que chaque livre ait une source existante. Il ne modifie ni sujet, ni sources, ni édition. Les notices sans indication d'édition et les variantes ne sont pas fusionnées. Les relations nouvelles sont des décisions pédagogiques fondées sur ces sommaires et préfaces, pas des affirmations que les auteurs imposent ces livres précis.

## Application et retour arrière

Après restauration du dump 333 vérifié, lancer séparément depuis la racine du dépôt dans une base de test PostgreSQL 17 :

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/data/334_study_paths_preview.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/data/334_study_paths.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f scripts/tests/334_dependency_cycles.sql
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/10_validate_database.sql
```

La prévisualisation effectue les mêmes opérations dans une transaction qui s'annule à la fin ; les anciennes dépendances doivent correspondre exactement à leurs manifestes, trigger de prévention des cycles actif. L'annulation suivante retire uniquement les neuf lignes ajoutées si leurs clés, natures et notes sont intactes. Faire le retour arrière dans l'ordre inverse des modifications ultérieures ; le schéma ne permet pas de distinguer des lignes recréées à l'identique.

```bash
psql -X -v ON_ERROR_STOP=1 -d agregation_enriched_333 -f sql/data/334_study_paths_undo.sql
```

Le [runner isolé](../scripts/bash/restore_334_graph_test.sh) vérifie le SHA-256 du dump 333, les 23 empreintes avant, les 22 empreintes hors dépendance après, les six refus attendus, l'égalité prévisualisation/application, l'annulation/rejeu, la fermeture transitive, les profondeurs, les ordres d'étude et trois refus de cycles. Il conserve son cluster arrêté et les résultats dans le nouveau répertoire de test. Utiliser PostgreSQL 17, port loopback 55474 libre et un chemin nouveau. Le [journal](../logs/metadata/334_graph_execution.md) documente les résultats observés.

```bash
python3 scripts/review/roadmap_arithmetic_334.py
bash scripts/bash/restore_334_graph_test.sh /usr/lib/postgresql/17/bin ../test334-graph
```
