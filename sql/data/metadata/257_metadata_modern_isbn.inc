CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1601,'Éléments d’analyse et d’algèbre','Pierre COLMEZ','Les éditions de l’École Polytechnique','Les éditions de l’École Polytechnique',2009,2009,NULL,'1re édition','9782730215633'),
(1604,'Analyse numérique et équations différentielles','Jean-Pierre DEMAILLY','EDP Sciences','EDP Sciences',2006,2006,NULL,'3e édition',NULL),
(1610,'Oraux X-ENS : Algèbre 3','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Cassini',2013,2013,NULL,'2e édition','9782842251666'),
(1618,'Variables complexes','Ahmed LESFARI','Ellipses','Ellipses',2014,2014,NULL,NULL,'9782729886905'),
(1619,'Fonction d’une variable complexe','Francis MAISONNEUVE','Bréal','Presses des Mines',2013,2013,NULL,NULL,NULL),
(1629,'Analyse réelle et complexe','Walter RUDIN','Dunod','Dunod',2009,2009,NULL,'3e édition','9782100534470'),
(1643,'Introduction à l''analyse numérique matricielle et à l''optimisation','Philippe G. CIARLET','Dunod','Dunod',2007,2007,NULL,NULL,'9782100508082'),
(1646,'Programmation Python par la pratique','Julien GUILLOD','Dunod','Dunod',2024,2024,NULL,'2e édition',NULL),
(1677,'Exercices corrigés d''analyse pour le CAPES et l''agrégation interne','Guy AULIAC; Jean-Yves CABY','Ellipses','Ellipses',2005,2005,NULL,NULL,'9782729822644');
\ir shared/snapshot_books.inc
\ir shared/check_print_253.inc
\ir shared/apply_edition_isbn.inc
