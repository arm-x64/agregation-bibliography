-- Stored order is dependent book, then prerequisite.
SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.dependency IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE edges_336 (LIKE public.dependency INCLUDING CONSTRAINTS,
 PRIMARY KEY (book_id, prerequisite_id)) ON COMMIT DROP;
INSERT INTO pg_temp.edges_336 (book_id,prerequisite_id,kind,note) VALUES
 (676,1695,'RECOMMENDED','[336 X78] Revoir lois discrètes, indépendance et espérance avec Darracq et Rombaldi avant les probabilités fondées sur la mesure de Garet et Kurtzmann, qui présente lui-même le tronc commun de L3.'),
 (2221,676,'RECOMMENDED','[336 X94] Revoir intégration de Lebesgue, lois des variables aléatoires et modes de convergence avec Garet et Kurtzmann avant le traitement approfondi du conditionnement de Lacroix et Mazliak ; ce dernier présente ses propres généralités.'),
 (780,2221,'ESSENTIAL','[336 calcul stochastique] Maîtriser l’espérance conditionnelle par rapport à une tribu et ses propriétés (Lacroix et Mazliak ou cours équivalent) pour les martingales et l’intégration stochastique chez Lessard ; son chapitre 1 rappelle ces prérequis.'),
 (2219,2220,'RECOMMENDED','[336 X94] Revoir mesure, intégration et convergence en loi chez Billingsley avant les théorèmes limites et processus de Durrett (5e éd.), dont le chapitre 1 reprend lui-même la théorie de la mesure.'),
 (780,2219,'RECOMMENDED','[336 calcul stochastique] Revoir martingales et mouvement brownien chez Durrett (5e éd., chapitres 4 et 7) avant les exemples de calcul stochastique de Lessard ; la définition du mouvement brownien est développée au chapitre 2 de ce dernier.'),
 (585,1695,'ESSENTIAL','[336 Markov] Maîtriser probabilité conditionnelle, indépendance et espérance discrète (Darracq et Rombaldi) pour les transitions des chaînes de Markov chez Collet ; son éditeur suppose ces bases probabilistes, pas de théorie de la mesure préalable.'),
 (585,3211,'ESSENTIAL','[336 Markov] Maîtriser le produit et les puissances de matrices ainsi que les vecteurs propres (Anton et Rorres, chapitres 1 et 5) pour les distributions invariantes et les applications aux moteurs de recherche de Collet ; compétence d’algèbre linéaire explicitement requise.'),
 (585,1693,'ESSENTIAL','[336 Markov] Maîtriser dérivées, intégrales élémentaires et limites (Rombaldi) pour les temps exponentiels et les processus de Poisson et Markov en temps continu chez Collet ; l’éditeur suppose les bases du calcul différentiel et intégral.'),
 (2226,1695,'ESSENTIAL','[336 Markov] Maîtriser les probabilités élémentaires, notamment conditionnement et variables discrètes (Darracq et Rombaldi), pour la théorie et la simulation des chaînes finies chez Häggström ; sa préface suppose un cours de probabilités ou de statistique et de programmation, mais aucun cours de Markov préalable.'),
 (564,2231,'RECOMMENDED','[336 X84] Revoir estimateurs, biais, variance et tests (Cadre et Vial) avant les mises en situation et travaux pratiques de modélisation de Chabanol et Ruch ; leur ouvrage développe lui-même les bases de statistique.'),
 (1459,2231,'RECOMMENDED','[336 X103] S’exercer sur l’estimation et les tests élémentaires avec Cadre et Vial avant les applications plus approfondies de Rivoirard et Stoltz ; ce dernier constitue aussi un cours complet de statistique.');
