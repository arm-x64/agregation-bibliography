-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_335 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_335 (book_id,prerequisite_id,kind,note) VALUES
 (1498,1693,'RECOMMENDED','[335 séries] Revoir limites, continuité et exemples de convergence avec Rombaldi avant les séries numériques et séries de fonctions d’El Amrani, qui expose lui-même les notions essentielles.'),
 (453,1498,'RECOMMENDED','[335 H170] S’exercer sur le rayon de convergence, les séries entières et la convergence uniforme sur les compacts avec El Amrani avant les développements locaux des fonctions holomorphes chez Amar et Matheron ; ce dernier est aussi un cours d’initiation.'),
 (1077,1498,'ESSENTIAL','[335 Fourier] Maîtriser les séries numériques, l’intégration élémentaire et le passage à la limite uniforme (El Amrani ou cours équivalent) pour les arguments sur les séries de Fourier du volume I de Stein et Shakarchi ; le volume introduit lui-même la théorie de Fourier.'),
 (2995,1487,'ESSENTIAL','[335 Fourier] Maîtriser l’intégrale de Lebesgue, Fubini, la convergence dominée et les espaces Lp avec Briane et Pagès pour les résultats sur la convolution et la transformation de Fourier chez El Amrani ; pas de lecture intégrale imposée.'),
 (735,2995,'RECOMMENDED','[335 ondelettes] Revoir bases orthonormées, Parseval, convolution et transformation de Fourier (El Amrani) avant l’exposé des ondelettes de Kahane et Lemarié-Rieusset ; la première partie historique peut se lire directement.'),
 (3003,2995,'RECOMMENDED','[335 distributions] Revoir les transformations de Fourier des fonctions, convolution et espaces de Hilbert (El Amrani) avant leur extension aux distributions dans les chapitres avancés de Bony, qui reprend les outils de base.'),
 (1529,1077,'RECOMMENDED','[335 Fourier complexe] Le volume II de Stein et Shakarchi traite notamment les transformées par intégration sur des contours : revoir les transformées usuelles et leur inversion au volume I. Les premiers chapitres d’analyse complexe sont indépendants.'),
 (1018,1077,'RECOMMENDED','[335 Fourier discret] Revoir les caractères et les formules de Fourier sur les groupes abéliens finis (Stein et Shakarchi, volume I, chapitre 7) avant la théorie algébrique plus large de Peyré, qui l’introduit lui-même.'),
 (1018,1064,'ESSENTIAL','[335 algèbre] Maîtriser groupes, morphismes, quotients et corps (Risler et Boyer) pour comprendre dualité et représentations de groupes finis chez Peyré ; le lecteur peut connaître ces notions par un autre cours.'),
 (3214,1077,'RECOMMENDED','[335 EDP] Revoir les séries de Fourier et les transformations intégrales (Stein et Shakarchi, volume I) avant les problèmes aux limites et la transformation du chapitre 5 de Pinsky (AMS 2011, ISBN 9780821868898), qui développe ses propres méthodes. Le titre exact du nœud L6 reste incertain.');
