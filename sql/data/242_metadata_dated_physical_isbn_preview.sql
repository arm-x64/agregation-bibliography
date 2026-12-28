BEGIN;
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
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1177 OR (SELECT count(*) FROM book_author)<>3710 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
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
