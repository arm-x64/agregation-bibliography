CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(925,'Géométries affine, projective et euclidienne','Claude TISSERON','Hermann','Hermann',2001,2001,NULL,'2e édition','9782705614416'),
(1080,'Exercices d’algèbre','Aviva SZPIRGLAS','Cassini','Cassini',2001,2001,'1re édition','1re édition','9782842250270'),
(1463,'Algèbre linéaire','Michel COGNET','Bréal','Bréal',2000,2000,NULL,NULL,'9782842916060'),
(1937,'40 thèmes illustrés par le numérique pour l’agrégation interne de mathématiques : développements, exercices et figures avec Python, Geogebra et LibreOffice','Sébastien PERONNO','Ellipses','Ellipses',2026,2026,NULL,NULL,'9782340113725'),
(1991,'Leçons d''oral pour l''agrégation de mathématiques : Seconde épreuve, les exercices','Jean-Étienne ROMBALDI','De Boeck Sup','De Boeck Sup',2019,2019,NULL,'1re édition','9782807321540'),
(2420,'Algèbre bilinéaire','Michel COGNET','Bréal','Bréal',2002,2002,NULL,NULL,'9782842918392'),
(2425,'Calcul différentiel pour la licence : Cours, exercices et problèmes résolus','Paul DONATO','Dunod','Dunod',2000,2000,NULL,NULL,'9782100047239'),
(2490,'Thèmes pour l''agrégation de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences','EDP Sciences',1999,1999,'1re édition','1re édition','9782868834072'),
(2509,'Analyse à une variable réelle','Alain TISSIER; Jean-Noël MIALET','Bréal','Bréal',2000,2000,NULL,NULL,'9782842916077');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
