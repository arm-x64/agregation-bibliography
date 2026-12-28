-- Stored direction: dependent book, then prerequisite. No persistent staging objects.
SET LOCAL search_path = pg_catalog, public, pg_temp;
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_322 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_322 (book_id, prerequisite_id, kind, note) VALUES
 (1064, 2412, 'RECOMMENDED', '[322 H115] Revoir Bézout et les congruences avant le chapitre 1 sur Z et Z/nZ, qui reprend ces notions.'),
 (756, 1064, 'RECOMMENDED', '[322 H132] Revoir les racines des polynômes et les corps avant de chercher les valeurs propres sur un corps donné.'),
 (3089, 756, 'RECOMMENDED', '[322 X34] Revoir les exemples de matrices et de polynômes caractéristiques pour les chapitres XIII et XIV de Lang.'),
 (3097, 3089, 'ESSENTIAL', '[322 X76] Maîtriser les extensions algébriques et les bases de la théorie de Galois pour les chapitres avancés sur les corps de nombres.'),
 (3097, 453, 'ESSENTIAL', '[322] Maîtriser les fonctions holomorphes et leurs singularités pour les chapitres 16 et 18 sur les fonctions zêta et L.');
