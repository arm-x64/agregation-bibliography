CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1653,'Exercices pour le CAPES mathématiques (externe et interne) et l''agrégation interne. Volume 1 : Algèbre arithmétique et géométrie','Dany-Jack MERCIER',NULL,'Publibook',NULL,2005,NULL,NULL,'9782748309959'),
(1655,'Annales de l''agrégation interne de mathématiques 2005 à 2013 : 18 problèmes corrigés de la session 2013 avec rappels de cours','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',NULL,'Publibook',NULL,2013,NULL,NULL,'9782342009408'),
(1670,'Analyse : la bonne méthode au bon moment !','Éric SOROSINA','Ediscience','Ediscience',NULL,2003,NULL,'Nouvelle édition','9782100068104'),
(1681,'Agrégation interne : analyse résumés de cours et exercices','Georges SKANDALIS',NULL,'Calvage & Mounet',NULL,2024,NULL,'2e édition revue et augmentée','9782493230195'),
(1687,'Algèbre et géométrie : la bonne méthode au bon moment !','Éric SOROSINA',NULL,'Ediscience',NULL,2004,NULL,NULL,'9782100484454'),
(1689,'Analyse MPSI : cours méthodes et exercices corrigés','Jean-Marie MONIER','Dunod','Dunod',NULL,2006,NULL,'5e édition','9782100498376'),
(1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences','EDP Sciences',2004,2004,NULL,NULL,'9782868836816');
\ir shared/snapshot_books.inc
\ir shared/check_dated_223.inc
\ir shared/apply_edition_isbn.inc
