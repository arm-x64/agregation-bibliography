-- Stored order is (dependent, prerequisite). X102 is deliberately absent.
SET LOCAL search_path = pg_catalog, public, pg_temp;
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_323 (LIKE public.dependency INCLUDING CONSTRAINTS,
    PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_323 (book_id, prerequisite_id, kind, note) VALUES
 (1695, 529, 'RECOMMENDED', '[323 X83] S’exercer à compter les issues équiprobables. Le chapitre 1 reprend les dénombrements.'),
 (2231, 1695, 'ESSENTIAL', '[323 X93] Maîtriser les variables discrètes, l’indépendance et l’espérance pour calculer le biais et le risque dans le modèle de pile ou face.'),
 (2220, 1695, 'ESSENTIAL', '[323] Maîtriser les probabilités combinatoires et discrètes et le calcul sur les événements avant le chapitre 1 de Billingsley.'),
 (2220, 1693, 'ESSENTIAL', '[323] Maîtriser les limites de suites et le calcul différentiel réel. Billingsley suppose aussi les séries numériques.'),
 (1030, 2220, 'RECOMMENDED', '[323 X108] Revoir la convergence en loi et le théorème central limite au chapitre 5 de Billingsley pour les approximations asymptotiques.'),
 (1030, 2231, 'RECOMMENDED', '[323] Étudier le biais et le risque quadratique sur l’exemple de pile ou face avant de comparer des estimateurs dans un modèle général.');
