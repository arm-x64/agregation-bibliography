CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(690,'Thèmes d’Analyse pour l’agrégation','Stéphane GONNORD; Nicolas TOSEL','Calcul différentiel','Ellipses',NULL,1998,NULL),
(691,'Cours de mathématiques spéciales','Bernard GOSTIAUX','Tome 1- Algèbre','PUF',NULL,1993,NULL),
(692,'Cours de mathématiques spéciales','Bernard GOSTIAUX','Tome 2- Topologie et analyse réelle','PUF',NULL,1993,NULL),
(693,'Cours de mathématiques spéciales','Bernard GOSTIAUX','Tome 3- Analyse fonctionnelle et calcul différentiel','PUF',NULL,1993,NULL),
(694,'Cours de mathématiques spéciales','Bernard GOSTIAUX','Tome 4- Géométrie affine et métrique','PUF',NULL,1995,'9782130470274'),
(695,'Cours de mathématiques spéciales','Bernard GOSTIAUX','Tome 5- Géométrie : arcs et nappes','PUF',NULL,1995,'9782130471318'),
(696,'Mathématiques pour la modélisation et le calcul scientifique','Thierry GOUDON',NULL,'ISTE',NULL,2017,'9781784052317'),
(704,'Débuter en algorithmique avec Matlab et Scilab','Jean-Pierre GRENIER',NULL,'Ellipses',NULL,2007,'9782729831387'),
(721,'Arithmétique','Marc HINDRY',NULL,'Calvage & Mounet',2008,2008,'9782916352046'),
(722,'Éléments d’analyse fonctionnelle','Francis HIRSCH; Gilles LACOMBE',NULL,'Masson',1997,1997,'9782225855733'),
(727,'Coniques projectives, affines et métriques','Bruno INGRAO',NULL,'Calvage & Mounet',2011,2011,'9782916352121'),
(733,'L’essentiel en théorie des probabilités','Jean JACOD; Philip PROTTER',NULL,'Cassini',NULL,NULL,'9782842250508'),
(734,'Éléments de mathématiques discrètes','Mathieu JAUME',NULL,'Ellipses',NULL,2016,'9782340014800');
\ir shared/snapshot_books.inc
\ir shared/check_volumes_310.inc
\ir shared/apply_year_isbn.inc
