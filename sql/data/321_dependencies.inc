-- Shared manifest for apply, preview and undo. Direction is dependent -> prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_321 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_321 (book_id, prerequisite_id, kind, note) VALUES
 (1349, 1693, 'RECOMMENDED', '[321] Revoir suites et continuité sur la droite réelle avant de généraliser aux espaces métriques.'),
 (453, 1693, 'RECOMMENDED', '[321] Revoir dérivation réelle et formule de Taylor avant les développements des fonctions holomorphes.'),
 (3007, 1349, 'ESSENTIAL', '[321] Maîtriser ouverts, complétude et applications linéaires continues avant les théorèmes de Banach.'),
 (3007, 1487, 'ESSENTIAL', '[321] Maîtriser mesure, intégrale de Lebesgue et convergence dominée pour les espaces Lp et de Sobolev.'),
 (1629, 3007, 'RECOMMENDED', '[321] Pour les chapitres IV et V, revoir Hilbert et Banach. Rudin introduit lui-même les bases.'),
 (1078, 1349, 'RECOMMENDED', '[321] Revoir ouverts, compacts et espaces normés avant la mesure de Lebesgue et les espaces de Hilbert.');
