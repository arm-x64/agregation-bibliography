CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1442,'Algèbre linéaire numérique','Grégoire ALLAIRE; Sidi Mahmoud KABER','Ellipses','Ellipses',2002,2002,NULL,NULL,'9782729810016'),
(1451,'Oraux X-ENS : Analyse 4','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Cassini',2012,2012,NULL,'1re édition','9782842251574'),
(1497,'Théorie des nombres','Daniel DUVERNEY','Dunod','Dunod',2007,2007,NULL,'2e édition revue et corrigée','9782100512348'),
(1515,'Aléatoire : Introduction à la théorie et au calcul des probabilités','Sylvie MÉLÉARD','Les éditions de l’École Polytechnique','Les éditions de l’École Polytechnique',2011,2011,NULL,'1re édition','9782730215756'),
(1528,'Les matrices','Denis SERRE','Dunod','Dunod',2001,2001,NULL,NULL,'9782100055159'),
(1529,'Complex Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton University Press','Princeton University Press',2003,2003,NULL,NULL,'9780691113852'),
(1534,'Théorie des groupes','Félix ULMER','Ellipses','Ellipses',2012,2012,NULL,'1re édition','9782729876319'),
(1599,'Analyse complexe','Mourad CHOULLI','De Boeck','De Boeck',2020,2020,NULL,'1re édition','9782807327498');
\ir shared/snapshot_books.inc
\ir shared/check_print_253.inc
\ir shared/apply_edition_isbn.inc
