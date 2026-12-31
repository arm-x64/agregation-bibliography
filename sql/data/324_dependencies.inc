-- Stored order is dependent book, then prerequisite. No persistent staging objects.
SET LOCAL search_path = pg_catalog, public, pg_temp;
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_324 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_324 (book_id, prerequisite_id, kind, note) VALUES
 (1105, 1693, 'RECOMMENDED', '[324 H126] Revoir dérivation, intégration et suites réelles pour l’interpolation, la quadrature et les méthodes itératives ; Demailly reprend les rappels nécessaires.'),
 (2993, 1096, 'RECOMMENDED', '[324 T1] Revoir la différentielle, les dérivées supérieures et les extrema (partie VI) avant les chapitres d’optimisation d’Allaire.'),
 (2037, 2993, 'RECOMMENDED', '[324 X132] Travailler les bases de l’optimisation avant les exercices sur les projections convexes et la dualité ; Hiriart-Urruty comporte des rappels de cours.'),
 (526, 2037, 'ESSENTIAL', '[324] Maîtriser les conditions d’optimalité et les multiplicateurs de Lagrange avant les algorithmes de Bonnans et al., qui supposent cette théorie connue.'),
 (2993, 3007, 'RECOMMENDED', '[324] Revoir Hilbert, les formulations variationnelles et les espaces de Sobolev en préparation des chapitres 3 et 4 d’Allaire, qui développent eux-mêmes ce cadre.');
