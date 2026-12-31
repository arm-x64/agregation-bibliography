CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2448,'Méthodes de la statistique et du calcul des probabilités','Paul JAFFARD','Masson','Masson',1986,1986,NULL,'2e édition','9782225809415'),
(2454,'Cours de mathématiques supérieures et spéciales : tome 3','Hervé LEHNING','Masson','Masson',1985,1985,NULL,NULL,'9782225806797'),
(2465,'Methodix : Analyse','Xavier MERLIN','Ellipses','Ellipses',1994,1994,NULL,NULL,'9782729843366'),
(2488,'Problèmes corrigés d''analyse numérique','Jean-Étienne ROMBALDI','Masson','Masson',1996,1996,NULL,NULL,'9782225852213'),
(2498,'Les plus grands classiques des concours','Steeve SARFATI; Hervé MULLER','Bréal','Bréal',1999,1999,NULL,NULL,'9782842913953'),
(2499,'Exercices de mathématiques avec solutions et rappels de cours : tome 1 : Algèbre','Michel SERFATI','Belin','Belin',1987,1987,NULL,'Nouvelle édition refondue','9782701110479'),
(2501,'Exercices de mathématiques avec solutions et rappels de cours : tome 3 : Analyse II','Michel SERFATI','Belin','Belin',1987,1987,NULL,'Nouvelle édition refondue','9782701110462'),
(2502,'Exercices de mathématiques avec solutions et rappels de cours : tome 4 : Géométrie et cinématique','Michel SERFATI','Belin','Belin',1987,1987,NULL,'Nouvelle édition refondue','9782701110448'),
(2503,'La géométrie du triangle','Yvonne SORTAIS; René SORTAIS','Hermann','Hermann',1987,1987,NULL,NULL,'9782705614195'),
(2504,'Géométrie de l''espace et du plan','Yvonne SORTAIS; René SORTAIS','Hermann','Hermann',1988,1988,NULL,NULL,'9782705614249'),
(2508,'Géométries affine, projective et euclidienne','Claude TISSERON','Hermann','Hermann',1983,1983,NULL,NULL,'9782705614089'),
(2511,'Présentation algébrique de la géométrie classique','Lucas VIENNE','Vuibert','Vuibert',1996,1996,NULL,NULL,'9782711788385');
\ir shared/snapshot_books.inc
\ir shared/check_print_249.inc
\ir shared/apply_edition_isbn.inc
