CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE,new_pub text,old_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(913,'Maths Sup & Spé, Algèbre','Michel SERFATI',NULL,'Belin',NULL,1995,'9782701117959','Belin',NULL),
(914,'Les matrices, théorie et pratique','Denis SERRE',NULL,'Dunod',NULL,2001,NULL,'Dunod',NULL),
(916,'Algèbre linéaire- Échappée décisive dans un territoire splendide','Patrice TAUVEL',NULL,'Calvage & Mounet',NULL,2023,'9782493230058','Calvage & Mounet',NULL),
(922,'Les nombres premiers','Gérald TENENBAUM; Michel MENDÈS FRANCE',NULL,'PUF (Que sais-je ?)',NULL,NULL,'9782130483991','PUF (Que sais-je ?)',NULL),
(923,'Analyse mathématique','Frédéric TESTARD',NULL,'Calvage & Mounet',NULL,2012,'9782916352114','Calvage & Mounet',NULL),
(924,'Les maths pour l’agreg','Olivier TEYTAUD; Christophe ANTONINI; Pierre BORGNAT; Annie CHÂTEAU; Édouard LEBEAU',NULL,'Dunod',NULL,2007,NULL,'Dunod',NULL),
(926,'Mathématiques générales : exercices avec solutions','Alain TISSIER',NULL,'Bréal',1995,1995,'9782853948234','Bréal','2e édition'),
(929,'Thème de probabilité et statistiques','Paul S. TOULOUSE',NULL,'Dunod',NULL,1999,'9782100043088','Dunod',NULL),
(931,'Exercices de géométrie élémentaires','Bernard TRUFFAULT',NULL,'IREM Pays de',NULL,1996,'9782863000243','IREM des Pays de la Loire',NULL),
(932,'Foundations of mathematical analysis','John K. TRUSS',NULL,'Oxford',NULL,1997,NULL,'Oxford',NULL),
(934,'anneaux, corps, résultant','Félix ULMER',NULL,'Ellipses',NULL,2018,NULL,'Ellipses',NULL),
(942,'Distributions, analyse microlocale, équations aux dérivées partielles','Claude WAGSCHAL',NULL,'Hermann',NULL,2011,'9782705680817','Hermann',NULL),
(944,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS','Analyse','Vuibert',2002,2002,'9782711789573','Vuibert',NULL),
(945,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS','Arithmétique','Vuibert',2002,2002,'9782711789535','Vuibert',NULL),
(946,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS','Géométrie','Vuibert',2002,2002,'9782711789542','Vuibert',NULL),
(947,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS','Probabilités','Vuibert',2002,2002,'9782711789580','Vuibert',NULL),
(951,'Principes d’analyse fonctionnelle','Michel WILLEM',NULL,'Cassini',NULL,NULL,'9782842251208','Cassini',NULL),
(952,'Geometry and Symmetry','Paul B. YALE',NULL,'Dover',NULL,NULL,'9780486657790','Dover',NULL),
(954,'Mathématiques appliquées L3','Rémi ABGRALL; Sophie ABGRALL; Didier AUSSEL; Jean-Pierre DEDIEU; Robert DEVILLE; Charles DOSSAL; Jean-Charles FAUGÈRE; Patrick FISHER; Philippe GABORIT; Khodor KHADRA; Alain-Yves LE ROUX; Pierre MARÉCHAL; Pierre PESNEAU; Mohab SAFEY EL DIN; Philippe THIEULLEN; Jacques-Arthur WEIL; Alain YGER',NULL,'Pearson',NULL,2009,NULL,'Pearson',NULL),
(957,'Un max de math','Maxime ZAVIDOVIQUE',NULL,'Calvage & Mounet',NULL,2013,'9782916352299','Calvage & Mounet',NULL);
\ir shared/snapshot_books.inc
\ir shared/check_volumes_317.inc
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'publisher') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
