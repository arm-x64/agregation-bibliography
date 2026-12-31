CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(202,'Computers and intractability','Michael R. GAREY; David S. JOHNSON',NULL,NULL,'W. H. Freeman',1979,NULL),
(849,'Problèmes et théorèmes d’algèbre linéaires','Victor V. PRASOLOV',NULL,NULL,'Cassini',2007,NULL),
(1052,'Exercises in Fourier analysis','Thomas W. KÖRNER',NULL,NULL,'Cambridge',1993,NULL),
(1292,'Problèmes et théorèmes d''algèbre linéaire','Victor V. PRASOLOV',NULL,NULL,'Cassini',2007,NULL),
(2569,'Problèmes d’informatique fondamentale','Eric BADOUEL; Stéphane BOUCHERON; Anne DICKY; Antoine PETIT; Miklos SANTHA; Pascal WEIL; Marc ZEITOUN',NULL,NULL,'Springer',2001,NULL),
(2603,'Microcomputers and Mathematics','James William BRUCE; Peter John GIBLIN; Philip J. RIPPON',NULL,NULL,'Cambridge',1990,NULL),
(2636,'Approche fonctionnelle de la programmation','Guy COUSINEAU; Michel MAUNY',NULL,NULL,'Ediscience',1995,NULL),
(2761,'Exercises for Fourier Analysis','Thomas W. KÖRNER',NULL,NULL,'Cambridge',1993,NULL),
(2817,'Concepts in programming languages','John C. MITCHELL',NULL,NULL,'Cambridge',2002,NULL),
(2909,'La Machine de Turing','Alan TURING; Jean-Yves GIRARD',NULL,NULL,'Seuil',1995,NULL);
\ir shared/snapshot_books.inc
\ir shared/check_jury_296.inc
\ir shared/apply_year_isbn.inc
