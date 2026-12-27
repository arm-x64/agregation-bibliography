CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1476,'Cours de mathématiques, tome 2 : Analyse','Jean-Marie ARNAUDIÈS; Henri FRAYSSE','Dunod','Dunod',1991,1991,NULL,NULL,'9782040165017'),
(2404,'La leçon de géométrie à l''oral de l''agrégation','André AVEZ','Masson','Masson',1997,1997,NULL,'2e édition','9782225856280'),
(2406,'Analyse pour l''agrégation interne','André AVEZ','Masson','Masson',1998,1998,NULL,NULL,'9782225829512'),
(2414,'Exercices de calcul de probabilités','Gérard CALOT','Dunod','Dunod',1986,1986,NULL,NULL,'9782040018382'),
(2415,'Géométrie','Michel CARRAL','Ellipses','Ellipses',1995,1995,NULL,NULL,'9782729895402'),
(2427,'Analyse numérique et équations différentielles','Jean-Pierre DEMAILLY','EDP Sciences','Presses universitaires de Grenoble',1991,1991,NULL,NULL,'9782706104213');
\ir shared/snapshot_books.inc
\ir shared/check_print_249.inc
\ir shared/apply_edition_isbn.inc
