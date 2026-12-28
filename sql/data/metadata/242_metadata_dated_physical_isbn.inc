CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(559,'Calcul mathématique avec SAGE','Alexandre CASAMAYOU-BOUCAU; Nathann COHEN; Guillaume CONNAN; Thierry DUMONT; Laurent FOUSSE; François MALTEY; Matthias MEULIEN; Marc MEZZAROBBA; Clément PERNET; Nicolas M. THIÉRY; Paul ZIMMERMANN','CreateSpace','CreateSpace',2013,2013,NULL,NULL,'9781481191043'),
(563,'Digital image processing','Kenneth R. CASTLEMAN','Prentice Hall','Prentice Hall',1996,1996,NULL,NULL,'9780132114677'),
(688,'Matrix computations','Gene H. GOLUB; Charles F. VAN LOAN','Wiley','Johns Hopkins University Press',1996,1996,NULL,NULL,NULL),
(737,'Épreuve orale d’exemples et d’exercices : Agrégation interne/CAERPA mathématiques','Hassina KETRANE; Laëtitia ELINEAU','Dunod','Dunod',2016,2016,NULL,NULL,'9782100750290'),
(804,'Introduction to the theory of stability','David R. MERKIN','Springer','Springer',1997,1997,NULL,NULL,'9780387947617'),
(912,'Simulation of semi-conductor devices and processes','Siegfried SELBERHERR; Hannes STIPPEL; Ernst STRASSER','Springer','Springer',1993,1993,NULL,NULL,'9783211825044'),
(1455,'Éléments d’analyse fonctionnelle','Francis HIRSCH; Gilles LACOMBE','Dunod','Dunod',2009,2009,NULL,NULL,'9782100535941'),
(1500,'Exercices de mathématiques pour l’agrégation : Algèbre 1','Serge FRANCINOU; Hervé GIANELLA','Masson','Masson',1997,1997,NULL,NULL,'9782225831096'),
(3020,'Exercices de mathématiques oraux X-ENS, analyse 2','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Cassini',2009,2009,NULL,'2e édition revue et augmentée','9782842251413');
\ir shared/snapshot_books.inc
\ir shared/check_print_241.inc
\ir shared/apply_edition_isbn.inc
