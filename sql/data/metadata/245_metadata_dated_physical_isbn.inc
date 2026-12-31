CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(511,'Problèmes de géométrie commentés et rédigés','Marcel BERGER; Jean-Pic BERRY; Pierre PANSU; Xavier SAINT-RAYMOND','Cédic/Nathan','Cédic/Nathan',1982,1982,NULL,NULL,'9782712407209'),
(521,'Les corps non commutatifs','André BLANCHARD','PUF','PUF',1972,1972,NULL,NULL,'9782130322535'),
(557,'Formes différentielles','Henri CARTAN','Hermann','Hermann',2007,2007,NULL,NULL,'9782705667177'),
(601,'L’intégrale','Paul DEHEUVELS','PUF','PUF',1980,1980,NULL,NULL,'9782130366485'),
(756,'Linear Algebra','Serge LANG','Addison Wesley','Addison Wesley',1971,1971,NULL,'2e édition',NULL),
(840,'Cours d’Algèbre','Daniel PERRIN','ENSJF','ENSJF',1981,1981,NULL,NULL,'9782859290115'),
(892,'Analyse réelle et complexe','Walter RUDIN','Masson','Masson',1980,1980,NULL,NULL,'9782225484001'),
(1082,'Cours de Géométrie','Patrice TAUVEL','Dunod','Dunod',2000,2000,NULL,NULL,'9782100045921'),
(1129,'Géométrie, tome 2','Marcel BERGER','Nathan','Nathan',1977,1977,NULL,NULL,'9782712407025'),
(1310,'Analyse réelle et complexe. Cours et exercices','Walter RUDIN','Dunod','Dunod',1998,1998,'3','3','9782100040049'),
(1460,'Analyse complexe pour la Licence 3','Patrice TAUVEL','Dunod','Dunod',2006,2006,NULL,NULL,'9782100500741'),
(1634,'Corps commutatifs et théorie de Galois','Patrice TAUVEL','Calvage & Mounet','Calvage & Mounet',2008,2008,NULL,NULL,'9782916352060'),
(2409,'Géométrie : tome 1','Marcel BERGER','Nathan','Nathan',1977,1977,NULL,NULL,'9782712407018');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
