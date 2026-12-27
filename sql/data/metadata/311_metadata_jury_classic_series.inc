CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(640,'Lectures on linear partial differential equations','Gregory ESKIN',NULL,'AMS',NULL,2011,'9780821852842'),
(645,'POX- Exercices posés au petit oral de l’X','Xavier FAIRBANK; C. BEEF',NULL,'Ellipses',NULL,1992,'9782729888039'),
(652,'Exercices de topologie et analyse avec solutions','Georges FLORY','Tome 1- Topologie','Vuibert',NULL,NULL,'9782711721450'),
(653,'Exercices de topologie et analyse avec solutions','Georges FLORY','Tome 2- Fonctions, Variables','Vuibert',NULL,NULL,'9782711721467'),
(654,'Exercices de topologie et analyse avec solutions','Georges FLORY','Tome 3- Fonctions différentiables, intégrales multiples','Vuibert',NULL,NULL,'9782711721474'),
(655,'Exercices de topologie et analyse avec solutions','Georges FLORY','Tome 4- Séries, équations différentielles','Vuibert',NULL,NULL,'9782711721481'),
(657,'Les clefs pour les Mines','Françoise FONTANEZ; Bernard RANDÉ',NULL,'Calvage & Mounet',NULL,2009,'9782916352176'),
(668,'Algèbre et géométrie : Recueil d’exercices corrigés','Jean FRESNEL; Michel MATIGNON',NULL,'Hermann',2011,2011,'9782705680701'),
(670,'Algebraic Topology A first course','William FULTON',NULL,'Springer',NULL,1995,NULL),
(673,'Théorie des matrices','Félix R. GANTMACHER','Tome 1','Dunod',NULL,1966,NULL),
(674,'Théorie des matrices','Félix R. GANTMACHER','Tome 2','Dunod',NULL,1966,NULL),
(677,'Inequalities : a journey into linear analysis','David J. H. GARLING',NULL,'Cambridge',NULL,2007,NULL),
(689,'Thèmes d’Analyse pour l’agrégation','Stéphane GONNORD; Nicolas TOSEL','Topologie et Analyse fonctionnelle','Ellipses',1996,1996,'9782729896942');
\ir shared/snapshot_books.inc
\ir shared/check_volumes_310.inc
\ir shared/apply_year_isbn.inc
