CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(464,'Mathématiques. Première année de DEUG','François ARIBAUD; Jacques VAUTHIER','ESKA','ESKA',1995,1995,NULL,'4e éd.','9782869112919'),
(468,'Exercices résolus d’algèbre bilinéaire et géométrie du cours de Mathématiques tome 4','Jean-Marie ARNAUDIÈS; Pierre DELEZOIDE; Henri FRAYSSE','Dunod','Dunod',1996,1996,NULL,NULL,'9782100031023'),
(486,'Arithmétique et cryptologie','Gilles BAILLY-MAÎTRE','Ellipses','Ellipses',2012,2012,NULL,NULL,'9782729874889'),
(589,'Probabilités et statistiques','Alain COMBROUZE','PUF','PUF',1993,1993,NULL,NULL,'9782130460299'),
(602,'Formes quadratiques et groupes classiques','René DEHEUVELS','PUF','PUF',1981,1981,'3e édition','3e édition','9782130372073'),
(616,'Calcul infinitésimal','Jean DIEUDONNÉ','Hermann','Hermann',1992,1992,NULL,'2e édition','9782705659073'),
(814,'Exercices corrigés de mathématiques spéciales Analyse : topologie et séries','Jacques MOISAN; André VERNOTTE','Ellipses','Ellipses',1991,1991,NULL,NULL,'9782729891688'),
(826,'Le théorème de Gödel','Ernest NAGEL; James R. NEWMAN; Kurt GÖDEL; Jean-Yves GIRARD','Seuil','Seuil',1989,1989,'Grand format','Grand format','9782020106528'),
(828,'Bases mathématiques du calcul des probabilités','Jacques NEVEU','Masson','Masson',1970,1970,'2e édition revue et corrigée','2e édition revue et corrigée','9782225617874'),
(1067,'Théorie algébrique des nombres','Pierre SAMUEL','Hermann','Hermann',1971,1971,'2e édition','2e édition','9782705655891'),
(1481,'Géométrie','Michèle AUDIN','EDP Sciences','EDP Sciences',2006,2006,NULL,NULL,'9782868838834'),
(2515,'Éléments d''analyse pour l''agrégation','Claude ZUILY; Hervé QUEFFÉLEC','Masson','Masson',1995,1995,NULL,NULL,'9782225848841'),
(3015,'Fourier Series and Integrals','Harry DYM; Henry P. MCKEAN','Academic Press','Academic Press',1972,1972,NULL,NULL,'9780122264504');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
