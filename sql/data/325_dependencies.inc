-- Stored order is dependent book, then prerequisite. No persistent staging objects.
SET LOCAL search_path = pg_catalog, public, pg_temp;
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_325 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_325 (book_id, prerequisite_id, kind, note) VALUES
 (1105, 756, 'RECOMMENDED', '[325 Z59] Revoir matrices, valeurs et vecteurs propres chez Lang avant les systèmes à coefficients constants de Demailly (VII, § 2), notamment les trajectoires dans le plan.'),
 (2993, 1105, 'RECOMMENDED', '[325 L5] Revoir les systèmes linéaires à coefficients constants et les méthodes à un pas chez Demailly avant la semi-discrétisation des EDP paraboliques et le schéma en temps chez Allaire (§ 8.6, système 8.58).');
