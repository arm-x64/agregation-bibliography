-- Stored order is dependent, prerequisite. Notes delimit the required skills.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_327 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_327 (book_id, prerequisite_id, kind, note) VALUES
 (3207,1693,'ESSENTIAL','[327 Z55] Maîtriser la dérivation d’un produit et d’une composée pour vérifier les solutions et utiliser le facteur intégrant chez Boyce et DiPrima (chap. 2).'),
 (3207,3205,'RECOMMENDED','[327 Z59] Revoir les valeurs et vecteurs propres chez Strang (§ 6.1) avant les systèmes de Boyce et DiPrima (§ 7.5). Les § 7.2–7.3 proposent des rappels.'),
 (3208,1693,'ESSENTIAL','[327 Z57] Savoir dériver une composée et un produit pour justifier la séparation des variables et le facteur intégrant chez Nagle, Saff et Snider (§ 2.2–2.3).'),
 (3208,3206,'RECOMMENDED','[327 Z59] Revoir les vecteurs propres et la diagonalisation chez Lay, Lay et McDonald (§ 5.1–5.3) pour les systèmes du § 9.5 de Nagle, Saff et Snider. Le chapitre 5 permet une première approche par élimination.'),
 (3209,3207,'ESSENTIAL','[327 L5] Savoir résoudre les EDO linéaires homogènes des premier et second ordres à coefficients constants (Boyce et DiPrima, chap. 2–3) pour séparer les variables dans l’équation de la chaleur chez Farlow (leçon 5).'),
 (3210,3208,'ESSENTIAL','[327 L5] Savoir résoudre une EDO linéaire du second ordre et traiter les racines complexes (Nagle, Saff et Snider, § 4.2–4.3) pour le problème de Dirichlet chez Strauss (§ 4.1).'),
 (3210,3205,'ESSENTIAL','[327 L3] Savoir utiliser la diagonalisation orthogonale d’une matrice symétrique réelle (Strang, § 6.4) pour classifier les EDP du second ordre chez Strauss (§ 1.6).'),
 (3210,1096,'ESSENTIAL','[327 L3] Maîtriser les dérivées partielles, la règle de la chaîne et les intégrales multiples (Marco et al., parties VI et II) pour les changements de variables et les intégrations chez Strauss.');
