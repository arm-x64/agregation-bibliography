CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2461,'Cours de géométrie','Dany-Jack MERCIER','CSIPP','CSIPP',2014,2014,'4e édition','4e édition','9781499723519'),
(2612,'Cours de calcul différentiel (1977)','Henri CARTAN','Hermann','Hermann',1977,1977,'Nouvelle édition refondue et corrigée','Nouvelle édition refondue et corrigée','9782705658793'),
(2752,'Séries de Fourier et ondelettes','Jean-Pierre KAHANE; Pierre Gilles LEMARIÉ-RIEUSSET','Cassini','Cassini',1998,1998,'1re édition','1re édition','9782842250010');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
