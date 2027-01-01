-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_338 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_338 (book_id,prerequisite_id,kind,note) VALUES
 (557,1104,'RECOMMENDED','[338 T2] Revoir calcul de différentielles, dérivation de composées et fonctions implicites (Rouvière) avant les formes différentielles et la méthode du repère mobile de Cartan ; l’ouvrage de Cartan introduit lui-même des méthodes de calcul différentiel.'),
 (2350,557,'RECOMMENDED','[338 T11] S’exercer sur les formes différentielles et leur calcul en coordonnées euclidiennes chez Cartan avant les formes sur les variétés de Lafontaine ; ce dernier les introduit lui-même et ne requiert pas une lecture préalable de Cartan.'),
 (670,1349,'ESSENTIAL','[338 X174] Maîtriser espaces métriques, continuité et compacité (Tisseron) pour les homotopies, revêtements et invariants topologiques chez Fulton ; le cours de Harvard utilisant l’édition Springer 1995 suppose une connaissance des espaces métriques.'),
 (670,1064,'ESSENTIAL','[338 X176] Maîtriser groupes, morphismes, quotients et groupes abéliens (Risler et Boyer) pour les groupes fondamentaux et groupes d’homologie de Fulton ; le cours de Harvard utilisant l’édition 1995 exige ces bases de groupes.'),
 (670,557,'RECOMMENDED','[338 formes et homologie] Revoir les formes différentielles et le calcul en coordonnées chez Cartan avant les liens entre intégration, homologie et cohomologie de de Rham chez Fulton, dont la première partie rappelle des éléments de calcul dans le plan.'),
 (895,1481,'ESSENTIAL','[338 géométrie hyperbolique] Maîtriser distances, angles, isométries et géométrie euclidienne du plan (Audin) pour comparer les modèles hyperboliques de Sá Earp et Toubiana ; l’éditeur exige la connaissance de la géométrie euclidienne.'),
 (895,453,'ESSENTIAL','[338 surfaces de Riemann] Maîtriser fonctions holomorphes, transformations conformes et bases de variable complexe (Amar et Matheron) pour les surfaces de Riemann et les modèles conformes chez Sá Earp et Toubiana ; l’éditeur demande une familiarité minimale avec les fonctions analytiques.'),
 (895,670,'RECOMMENDED','[338 revêtements] Revoir groupe fondamental, revêtements et relèvements de chemins (Fulton) avant les questions de classification et de revêtement universel chez Sá Earp et Toubiana ; les chapitres d’introduction restent accessibles sans ce détour.');
