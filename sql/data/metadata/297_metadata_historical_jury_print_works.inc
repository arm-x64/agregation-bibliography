CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(681,'Histoires de mathématiciens et de physiciens','Simon GINDIKIN',NULL,NULL,'Cassini',2000,'9782842250232'),
(757,'Escapades arithmétiques','Frédéric LAROCHE',NULL,NULL,'Ellipses',2010,'9782729860097'),
(761,'Functional analysis','Peter D. LAX',NULL,NULL,'Wiley',2002,'9780471556046'),
(851,'Numerical recipes in Pascal','William PRESS; Brian FLANNERY; Saul TEUKOLSKY; William VETTERLING',NULL,NULL,'Cambridge',1989,'9780521375160'),
(939,'A course in algebra','Ernest B. VINBERG',NULL,NULL,'AMS',2003,'9780821834138'),
(940,'Fonctions holomorphes- Équations différentielles','Claude WAGSCHAL',NULL,NULL,'Hermann',2003,'9782705664565');
\ir shared/snapshot_books.inc
\ir shared/check_jury_296.inc
\ir shared/apply_year_isbn.inc
