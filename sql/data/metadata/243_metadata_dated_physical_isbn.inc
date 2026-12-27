CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(720,'Les fonctions analytiques','Michel HERVÉ','PUF','PUF',1982,1982,NULL,NULL,'9782130373483'),
(1446,'Analyse fonctionnelle : théorie et applications','Haïm BRÉZIS','Dunod','Dunod',1999,1999,NULL,NULL,'9782100043149'),
(1449,'Calcul intégral','Jacques FARAUT','Belin','Belin',2000,2000,NULL,NULL,'9782701127736'),
(1493,'Algèbre et géométrie','François COMBES','Bréal','Bréal',1998,1998,NULL,NULL,'9782842912024'),
(1631,'Cours d’arithmétique','Jean-Pierre SERRE','PUF','PUF',2013,2013,'4e éd.','4e éd.','9782130418351'),
(2410,'Mathématiques pour le CAPES et l''agrégation interne','Jean DE BIASI','Ellipses','Ellipses',1998,1998,'2e édition','2e édition','9782729858278'),
(3054,'Analyse fonctionnelle','Walter RUDIN','Ediscience','Ediscience',1995,1995,NULL,NULL,'9782840741138');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
