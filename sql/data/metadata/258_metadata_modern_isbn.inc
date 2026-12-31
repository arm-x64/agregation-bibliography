CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1998,'66 leçons pour l''agrégation de mathématiques avec 10 fiches de synthèse','Mathieu KIEFFER','Ellipses','Ellipses',2025,2025,NULL,'2e édition',NULL),
(2033,'Méthodes d''approximation : équations différentielles, applications Scilab','Sylvie GUERRE-DELABRIÈRE; Marie POSTEL','Ellipses','Ellipses',2004,2004,NULL,NULL,'9782729818654'),
(2038,'Équations aux dérivées partielles et leurs approximations','Brigitte LUCQUIN','Ellipses','Ellipses',2004,2004,NULL,NULL,'9782729818661'),
(2217,'De l''intégration aux probabilités','Olivier GARET; Aline KURTZMANN','Ellipses','Ellipses',2011,2011,NULL,NULL,'9782729870409'),
(2218,'Probabilités pour les non-probabilistes','Walter APPEL','H&H','H&K',2013,2013,NULL,NULL,'9782351412985'),
(2221,'Probabilités : variables aléatoires, convergences, conditionnement','Yves LACROIX; Laurent MAZLIAK','Ellipses','Ellipses',2006,2006,NULL,NULL,'9782729830441'),
(2231,'Statistique mathématique : Master 1 et Agrégation','Benoît CADRE; Céline VIAL','Ellipses','Ellipses',2012,2012,NULL,NULL,'9782729873233'),
(2284,'Annales du CAPES externe de mathématiques 2009 à 2011 + 2 problèmes corrigés','Dany-Jack MERCIER; Jean-Étienne ROMBALDI','Publibook','Publibook',2011,2011,NULL,NULL,'9782748363692');
\ir shared/snapshot_books.inc
\ir shared/check_print_253.inc
\ir shared/apply_edition_isbn.inc
