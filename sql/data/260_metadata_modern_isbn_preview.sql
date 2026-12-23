BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1993,'Exercices et problèmes corrigés pour l''agrégation de mathématiques','Jean-Étienne ROMBALDI','De Boeck Sup','De Boeck Sup',2018,2018,NULL,'1re édition',NULL),
(1994,'Objectif agrégation : pour les mathématiques','Vincent BECK; Jérôme MALICK; Gabriel PEYRÉ','H et K','H et K',2005,2005,NULL,'2e édition',NULL),
(2398,'Analyse : Licence 2 Mathématiques : Fonctions de plusieurs variables et géométrie analytique','Bruno AEBISCHER','Vuibert','Vuibert',2011,2011,NULL,NULL,'9782311002751'),
(2399,'Géométrie : Licence 3 Mathématiques : Géométrie affine, géométrie euclidienne et introduction à la géométrie projective','Bruno AEBISCHER','Vuibert','Vuibert',2011,2011,NULL,NULL,'9782311002768'),
(2412,'Thèmes d''arithmétique : avec plus de 85 exercices corrigés','Olivier BORDELLÈS','Ellipses','Ellipses',2006,2006,NULL,NULL,'9782729827144'),
(2422,'Analyse MPSI/PCSI : 1re année','Gilles COSTANTINI','De Boeck','De Boeck',2013,2013,NULL,NULL,'9782804166274'),
(2426,'Analyse : Cours et exercices corrigés','Ariel DUFETEL','Vuibert - CNED','Vuibert - CNED',2011,2011,NULL,NULL,'9782311002799'),
(2429,'Probabilités et statistiques pour le CAPES et l''agrégation interne','Jérôme ESCOFFIER','Ellipses','Ellipses',2006,2006,NULL,NULL,'9782729830694'),
(2450,'Géométrie pour le CAPES et l''agrégation','Yves LADEGAILLERIE','Ellipses','Ellipses',2002,2002,NULL,NULL,'9782729811488'),
(2451,'Géométrie : Exercices corrigés pour le CAPES de mathématiques avec résumés de cours et 600 figures','Yves LADEGAILLERIE','Ellipses','Ellipses',2004,2004,NULL,NULL,'9782729821982'),
(2468,'Analyse à plusieurs variables réelles','Jean-Noël MIALET; Christophe SCHNEIDER; Alain TISSIER','Bréal','Bréal',2002,2002,NULL,NULL,'9782842918408'),
(2471,'Probabilités : tome II : Master - Agrégation','Jean-Yves OUVRARD','Cassini','Cassini',2004,2004,NULL,'2e édition','9782842250867'),
(2492,'Interpolation et approximation : Cours et exercices résolus','Jean-Étienne ROMBALDI','Vuibert','Vuibert',2005,2005,NULL,NULL,'9782711771868'),
(2996,'Probabilités pour les non-probabilistes','Walter APPEL','H&K','H&K',2015,2015,NULL,'2e édition','9782351413265');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3732 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE b.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') THEN RAISE EXCEPTION 'Digital source must be investigated before print ISBN assignment'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET isbn=v.isbn,publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
