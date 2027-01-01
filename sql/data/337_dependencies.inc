-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_337 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_337 (book_id,prerequisite_id,kind,note) VALUES
 (1487,1693,'RECOMMENDED','[337 intégration] Revoir limites, continuité et calcul intégral classique avec Rombaldi avant la mesure et l’intégrale de Lebesgue chez Briane et Pagès, qui proposent eux-mêmes des rappels et préliminaires.'),
 (1078,1487,'RECOMMENDED','[337 mesure] S’exercer sur fonctions mesurables, convergence dominée, Fubini et espaces Lp avec Briane et Pagès avant l’approche du volume III de Stein et Shakarchi, qui construit la théorie de la mesure et de l’intégration.'),
 (1075,1078,'ESSENTIAL','[337 X159] Maîtriser mesure de Lebesgue, intégration et structure des espaces de Hilbert (Stein et Shakarchi, volume III ou cours équivalent) pour les théorèmes sur les espaces Lp et leurs duaux et les distributions du volume IV (chapitres 1–3).'),
 (1455,1349,'ESSENTIAL','[337 X159] Maîtriser espaces métriques, complétude, compacité et applications linéaires continues (Tisseron) pour les arguments sur les espaces fonctionnels, leurs duaux et les opérateurs chez Hirsch et Lacombe ; retenir les compétences, non une lecture intégrale.'),
 (1455,1487,'ESSENTIAL','[337 intégration] Maîtriser intégrale de Lebesgue, espaces Lp et convergence dominée (Briane et Pagès) pour les espaces de fonctions intégrables et les applications aux distributions et à Sobolev chez Hirsch et Lacombe.'),
 (570,1455,'RECOMMENDED','[337 opérateurs] Revoir espaces de Banach et de Hilbert, dualité, opérateurs compacts et premiers exemples spectraux (Hirsch et Lacombe) avant les exercices de Charles, Mbekhta et Queffélec, qui proposent des rappels de cours.'),
 (761,3211,'ESSENTIAL','[337 analyse fonctionnelle] Maîtriser applications linéaires, matrices et produits scalaires (Anton et Rorres) pour les opérateurs sur les espaces vectoriels normés chez Lax ; son éditeur suppose explicitement des bases d’algèbre linéaire.'),
 (761,1349,'ESSENTIAL','[337 X159] Maîtriser ouverts, fermés, compacité et continuité (Tisseron) pour la topologie des espaces fonctionnels chez Lax ; des bases de topologie générale sont explicitement supposées.'),
 (761,453,'ESSENTIAL','[337 analyse complexe] Maîtriser holomorphie, séries entières et intégration complexe (Amar et Matheron) pour les applications de l’analyse complexe aux algèbres de Banach et au spectre chez Lax ; l’éditeur suppose les bases de la variable complexe.'),
 (959,3003,'RECOMMENDED','[337 distributions] Revoir fonctions tests, dérivation au sens des distributions et convolution chez Bony avant les problèmes d’EDP de Zuily, qui introduit lui-même la théorie des distributions.'),
 (942,959,'RECOMMENDED','[337 analyse microlocale] Revoir distributions, Fourier et espaces de Sobolev chez Zuily avant les trois premiers chapitres de Wagschal, qui développent eux-mêmes la préparation indispensable à son chapitre d’EDP.'),
 (961,959,'RECOMMENDED','[337 distributions] Revoir définitions, support, dérivation, convolution et Sobolev dans le cours de Zuily avant les exercices de son recueil 2010 ; le recueil permet également de s’initier à la théorie par les exemples.');
