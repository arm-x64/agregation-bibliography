CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(9,'Élimination : le cas d''une variable','François APÉRY; Jean-Pierre JOUANOLOU','Hermann','Hermann',2006,2006,NULL,NULL,'9782705666552'),
(1510,'Les fonctions spéciales vues par les problèmes','Roland GROUX; Philippe SOULAT','Cépaduès','Cépaduès',2009,2009,NULL,NULL,'9782854288988');
\ir shared/snapshot_books.inc
\ir shared/check_print_253.inc
\ir shared/apply_edition_isbn.inc
