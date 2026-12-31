CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2444,'Précis de mathématiques : tome 4 : Mathématiques supérieures et spéciales','Daniel GUININ; François AUBONNET; Bernard JOPPIN','Bréal','Bréal',1993,1993,NULL,'3e édition','9782853946438'),
(2475,'Cours d''algèbre : Maîtrise de mathématiques','Julien QUERRÉ','Masson','Masson',1976,1976,NULL,NULL,'9782225441875'),
(2487,'Algorithmique numérique et Ada','Jean-Étienne ROMBALDI','Masson','Masson',1994,1994,NULL,NULL,'9782225843846'),
(2506,'Géométrie pour l''agrégation interne','Patrice TAUVEL','Masson','Masson',1997,1997,NULL,NULL,'9782225831140'),
(2548,'Mathématiques. Première année de DEUG','François ARIBAUD; Jacques VAUTHIER','ESKA','ESKA',1989,1989,NULL,'2e édition','9782869110205'),
(2560,'Algebra','Michael ARTIN','Prentice Hall','Prentice Hall',1991,1991,NULL,'1re édition',NULL),
(2620,'A concrete introduction to Higher Algebra','Lindsay N. CHILDS','Springer-Verlag','Springer-Verlag',1995,1995,NULL,'2e édition',NULL),
(2645,'L''intégrale','Paul DEHEUVELS','Que-sais-je? PUF','Que-sais-je? PUF',1986,1986,NULL,NULL,'9782130391739'),
(2696,'Méthodes modernes en géométrie','Jean FRESNEL','Hermann','Hermann',1996,1996,NULL,NULL,'9782705614379'),
(2720,'Les maths en tête, mathématiques pour M'' : Analyse','Xavier GOURDON','Ellipses','Ellipses',1998,1998,NULL,'1re édition','9782729844493'),
(2991,'Analyse 2, exercices. Agrégation de mathématiques','Stéfane FERMIGIER; Antoine CHAMBERT-LOIR','Dunod','Dunod',1999,1999,NULL,'2e édition','9782100045464'),
(2992,'Cours de mathématiques, tome 3 : Compléments d’analyse','Jean-Marie ARNAUDIÈS; Henri FRAYSSE','Dunod','Dunod',1989,1989,NULL,NULL,'9782040165253'),
(3014,'An introduction to chaotic dynamical systems','Robert L. DEVANEY','Addison-Wesley','Addison-Wesley',1989,1989,NULL,'2e édition','9780201130461'),
(3024,'Analyse mathématique I','Roger GODEMENT','Springer','Springer',1998,1998,NULL,NULL,'9783540632122');
\ir shared/snapshot_books.inc
\ir shared/check_print_253.inc
\ir shared/apply_edition_isbn.inc
