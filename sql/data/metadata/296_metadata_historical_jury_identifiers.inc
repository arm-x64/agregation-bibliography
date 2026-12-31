CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(447,'Exercices de valeurs propres de matrices','Mario AHUÉS; Françoise CHATELIN',NULL,NULL,'Masson',1989,'9782225817939'),
(510,'Géométrie vivante','Marcel BERGER',NULL,NULL,'Cassini',NULL,'9782842250355'),
(540,'Théorie de l’intégration Cours et exercices, 3ème édition','Marc BRIANE; Gilles PAGÈS',2004,'3e édition revue et augmentée','Vuibert',2004,'9782711771264'),
(782,'Algèbre pour la licence Cours et exercices (2ème édition)','Georges LION',NULL,'2e édition','Vuibert',NULL,'9782711789603');
\ir shared/snapshot_books.inc
\ir shared/check_jury_296.inc
\ir shared/apply_year_isbn.inc
