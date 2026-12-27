CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(717,'Applied and Computational Complex Analysis','Peter HENRICI','Volume 1','Wiley Interscience',NULL,1974,NULL),
(718,'Applied and Computational Complex Analysis','Peter HENRICI','Volume 2','Wiley Interscience',NULL,1977,NULL),
(719,'Applied and Computational Complex Analysis','Peter HENRICI','Volume 3','Wiley Interscience',NULL,1986,NULL),
(724,'Analyse mathématique : cours et exercices','Christian HOUZEL',NULL,'Belin',NULL,NULL,'9782701119649'),
(725,'Calcul scientifique T1','John HUBBARD; Florence HUBERT',NULL,'Vuibert',NULL,2006,'9782711771486'),
(726,'Calcul scientifique T2','John HUBBARD; Florence HUBERT',NULL,'Vuibert',NULL,2006,'9782711771493'),
(750,'Combinatorics : the Rota way','Joseph P. S. KUNG; Gian-Carlo ROTA; Catherine H. YAN',NULL,'Cambridge',NULL,2009,NULL),
(751,'Mesures, intégration et transformée de Fourier des fonctions','El Haj LAAMRI',NULL,'Dunod',NULL,2001,'9782100057009'),
(753,'Algèbre linéaire','Serge LANG','Tome 1','InterEditions',NULL,1976,NULL),
(754,'Algèbre linéaire','Serge LANG','Tome 2','InterEditions',NULL,1976,'9782729600020'),
(763,'Exercices corrigés de probabilités','Christian LEBOEUF; Jean GUÉGAND; Jean-Louis ROQUE; Patrick LANDRY',NULL,'Ellipses',NULL,NULL,'9782729887292'),
(767,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 1 : Topologie','Masson',NULL,1985,NULL),
(769,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 3 : Intégration et sommation','Masson',NULL,1985,NULL),
(771,'Mathématiques supérieures et spéciales','Hervé LEHNING','Tome 5 : Analyse fonctionnelle','Masson',NULL,1988,NULL),
(772,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome I- Algèbre 1','Ellipses',NULL,NULL,'9782729888336'),
(773,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome 2- Algèbre et géométrie','Ellipses',NULL,NULL,'9782729888343'),
(774,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome 3- Analyse 1','Ellipses',NULL,NULL,'9782729801533'),
(775,'Exercices corrigés de mathématiques posés aux oraux X-ENS','Éric LEICHTNAM; Xavier SCHAUER','Tome 4- Analyse 2','Ellipses',NULL,NULL,'9782729888350');
\ir shared/snapshot_books.inc
\ir shared/check_volumes_310.inc
\ir shared/apply_year_isbn.inc
