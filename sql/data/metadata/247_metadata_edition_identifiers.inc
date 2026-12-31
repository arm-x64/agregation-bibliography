CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1452,'Oraux X-ENS : Analyse 3','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Cassini',2014,2014,'2e édition','2e édition','9782842252144'),
(1459,'Statistique mathématique en action','Vincent RIVOIRARD; Gilles STOLTZ','Vuibert','Vuibert',2012,2012,'2e édition','2e édition','9782311007206'),
(2428,'Toute l''algèbre de la licence : Cours et exercices corrigés','Jean-Pierre ESCOFIER','Dunod','Dunod',2006,2006,'2e édition','2e édition','9782100489763');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
