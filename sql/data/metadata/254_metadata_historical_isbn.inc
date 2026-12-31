CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(3043,'Théorie des groupes de Lie classiques','Rached MNEIMNÉ; Frédéric TESTARD','Hermann','Hermann',1986,1986,NULL,NULL,'9782705660406'),
(3056,'Théorie des distributions','Laurent SCHWARTZ','Hermann','Hermann',1997,1997,NULL,NULL,'9782705655518'),
(3064,'Analyse harmonique réelle','Michel WILLEM','Hermann','Hermann',1995,1995,NULL,NULL,'9782705662875'),
(3104,'Groups and Representations','Jonathan L. ALPERIN; Rowen B. BELL','Springer','Springer',1995,1995,NULL,'1re édition',NULL),
(3143,'Differential Equations, Dynamical Systems and Linear Algebra','Morris W. HIRSCH; Stephen SMALE','Academic Press','Academic Press',1974,1974,NULL,'1re édition','9780123495501'),
(3149,'Les Contre-exemples en mathématiques','Bertrand HAUCHECORNE','Ellipses','Ellipses',1988,1988,NULL,'1re édition','9782729888060'),
(3153,'Fundamental Problems of Algorithmic Algebra','Chee-Keng YAP','Oxford','Oxford',2000,2000,NULL,NULL,'9780195125160'),
(3157,'A Course in Computational Algebraic Number Theory','Henri COHEN','Springer','Springer',1993,1993,NULL,'1re édition','9783540556404');
\ir shared/snapshot_books.inc
\ir shared/check_print_253.inc
\ir shared/apply_edition_isbn.inc
