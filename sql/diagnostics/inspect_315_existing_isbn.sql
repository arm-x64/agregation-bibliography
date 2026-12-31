BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(816,'Cours de mathématiques','Jean-Marie MONIER','Analyse 2 MPSI, PCSI, PTSI','Dunod',NULL,1996,'9782100030767'),
(817,'Cours de mathématiques','Jean-Marie MONIER','Analyse 3 MP, PSI, PC, PT','Dunod',NULL,1997,'9782100033669'),
(818,'Cours de mathématiques','Jean-Marie MONIER','Analyse 4 MP, PSI, PC, PT','Dunod',NULL,1997,'9782100034666'),
(819,'Cours de mathématiques','Jean-Marie MONIER','Algèbre 1 MPSI, PCSI, PTSI','Dunod',NULL,NULL,'9782100029747'),
(820,'Cours de mathématiques','Jean-Marie MONIER','Algèbre 2 MP, PSI, PC, PT','Dunod',NULL,1997,'9782100033126'),
(823,'Cours de mathématiques','Jean-Marie MONIER','Exercice d’algèbre et géométrie MP','Dunod',NULL,2001,'9782100059775'),
(824,'Le défi algébrique','Claude MUTAFIAN','Tome 1','Vuibert',NULL,1975,'9782711721412'),
(825,'Le défi algébrique','Claude MUTAFIAN','Tome 2','Vuibert',NULL,1976,'9782711721429'),
(829,'Martingales à temps discret','Jacques NEVEU',NULL,'Masson',NULL,1972,NULL),
(830,'Irrational numbers','Ivan NIVEN',NULL,'Mathematical Association',NULL,1956,NULL),
(832,'Computational geometry in C (second edition)','Joseph O’ROURKE',NULL,'Cambridge',NULL,1998,NULL),
(834,'Exercice d’Algèbre','Pascal ORTIZ',NULL,'Ellipses',NULL,2004,'9782729818579'),
(837,'Geometry- A comprehensive course','Daniel PEDOE',NULL,'Dover',1988,1988,'9780486658124'),
(842,'A=B','Marko PETROVŠEK; Herbert S. WILF; Doron ZEILBERGER',NULL,'A.K. Peters',NULL,1996,'9781568810638'),
(843,'Computational molecular biology- an algorithmic approach','Pavel PEVZNER',NULL,'MIT press',NULL,2000,NULL),
(845,'SZEGŐ G. Problems and Theorems in Analysis','George PÓLYA','Volume I','Springer Verlag',NULL,NULL,'9783540636403'),
(846,'SZEGŐ G. Problems and Theorems in Analysis','George PÓLYA','Volume II','Springer Verlag',NULL,NULL,'9783540636861'),
(849,'Problèmes et théorèmes d’algèbre linéaires','Victor V. PRASOLOV',NULL,'Cassini',2007,2007,'9782842250676');
\ir inspect_existing_isbn.inc
ROLLBACK;
