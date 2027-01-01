-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_333 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_333 (book_id,prerequisite_id,kind,note) VALUES
 (529,734,'RECOMMENDED','[333 H84] Revoir les ensembles, les relations et le raisonnement par récurrence avec Jaume avant les exercices de graphes et de dénombrement de Bories-Longuet et Ramírez Alfonsín, qui supposent seulement le vocabulaire et le raisonnement mathématiques de base.'),
 (582,529,'RECOMMENDED','[333 H79] S’exercer sur connexité, arbres et trajets eulériens avec Bories-Longuet et Ramírez Alfonsín (partie I) avant les problèmes et algorithmes de graphes de Cogis et Robert ; ce dernier ouvrage peut aussi servir d’introduction.'),
 (1074,529,'RECOMMENDED','[333 H79] Revoir les dénombrements multinomiaux, l’inclusion-exclusion et les fonctions génératrices avec Bories-Longuet et Ramírez Alfonsín avant les méthodes énumératives de Stanley (volume I, chapitres 1, 2 et 4).'),
 (1851,734,'RECOMMENDED','[333 H29] S’exercer sur les quantificateurs, la logique et les fonctions avec Jaume avant le calcul propositionnel et le calcul des prédicats du tome 1 de Cori et Lascar, qui ne suppose pas de cours préalable de logique.'),
 (1852,1851,'ESSENTIAL','[333 H29] Maîtriser la syntaxe et la sémantique du premier ordre, les preuves et la complétude (Cori et Lascar, tome 1) avant la formalisation arithmétique, les théorèmes de Gödel et la théorie des modèles du tome 2.'),
 (1848,734,'ESSENTIAL','[333 H37] Savoir manipuler ensembles, fonctions, mots et preuves par récurrence (Jaume) pour les arguments sur les automates, la calculabilité et les réductions chez Sipser ; le chapitre 0 fournit des rappels.'),
 (1848,1851,'RECOMMENDED','[333 H45] Revoir les formules du premier ordre, les quantificateurs et leur interprétation (Cori et Lascar, tome 1) pour la décidabilité de théories logiques chez Sipser (§ 6.2) ; les automates et la machine de Turing peuvent être étudiés avant cette lecture.'),
 (898,1848,'RECOMMENDED','[333 H37] Revoir automates finis, déterminisation et langages réguliers chez Sipser (chapitre 1) avant les développements sur les automates et transducteurs de Sakarovitch, dont le premier chapitre introduit lui-même les bases.'),
 (1550,734,'ESSENTIAL','[333 algorithmique] Savoir prouver par récurrence et suivre une définition inductive (Jaume) pour les invariants de boucle et la correction des algorithmes chez Cormen et al. (chap. 2–4) ; la préface de la 3e édition suppose des bases de preuve.'),
 (1550,582,'RECOMMENDED','[333 algorithmique] Revoir chemins, connexité et arbres avec Cogis et Robert avant les algorithmes de graphes chez Cormen et al. (partie VI) ; le début du livre et son appendice B rendent cette préparation facultative.'),
 (1106,1550,'ESSENTIAL','[333 algorithmique] Maîtriser les ordres de grandeur et l’analyse du coût algorithmique (Cormen et al., chap. 3–4) avant les algorithmes arithmétiques de Shoup ; sa préface suppose de la programmation et une introduction à l’analyse des algorithmes, mais pas de cours spécialisé de théorie des nombres.');
