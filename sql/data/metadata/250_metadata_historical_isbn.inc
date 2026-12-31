CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1477,'Cours de mathématiques, tome 1 : Algèbre','Jean-Marie ARNAUDIÈS; Henri FRAYSSE','Dunod','Dunod',1993,1993,NULL,NULL,'9782040164508'),
(1521,'Cours de mathématiques 3 : Topologie et éléments d’analyse','Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX','Dunod','Dunod',1998,1998,NULL,'Nouvelle édition','9782100041770'),
(1527,'Représentations linéaires des groupes finis','Jean-Pierre SERRE','Hermann','Hermann',1998,1998,NULL,'5e édition','9782705663520'),
(1617,'Éléments d’analyse fonctionnelle','Francis HIRSCH; Gilles LACOMBE','Dunod','Dunod',1999,1999,NULL,NULL,'9782100045716'),
(2389,'Cours de mathématiques spéciales : Volume 1 : Algèbre','Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX','Masson','Masson',1989,1989,NULL,'2e édition','9782225815010'),
(2396,'Exercices avec solutions : CPGE : tome 3 : Algèbre','Edmond RAMIS; Claude DESCHAMPS; Jacques ODOUX','Masson','Masson',1988,1988,NULL,NULL,'9782225813146'),
(2405,'La leçon d''analyse à l''oral de l''agrégation','André AVEZ','Masson','Masson',1997,1997,NULL,NULL,'9782225855252'),
(2411,'Best of mathématiques : Les meilleurs sujets de concours : deuxième année toutes filières','Jean-François BOUTILLON','Dunod','Dunod',2000,2000,NULL,NULL,'9782100045013'),
(2416,'Théorie des corps : la règle et le compas','Jean-Claude CARREGA','Hermann','Hermann',1989,1989,NULL,NULL,'9782705614027'),
(2435,'Cours de mathématiques spéciales : tome 1','Bernard GOSTIAUX','PUF','PUF',1993,1993,NULL,NULL,'9782130458357'),
(2436,'Cours de mathématiques spéciales : tome 2','Bernard GOSTIAUX','PUF','PUF',1993,1993,NULL,NULL,'9782130458364'),
(2437,'Cours de mathématiques spéciales : tome 3','Bernard GOSTIAUX','PUF','PUF',1993,1993,NULL,NULL,'9782130458494');
\ir shared/snapshot_books.inc
\ir shared/check_print_249.inc
\ir shared/apply_edition_isbn.inc
