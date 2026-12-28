BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_pub text,isbn text UNIQUE,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(25,'Geometry I and II','Marcel BERGER',NULL,NULL,NULL,'Springer',NULL,NULL),
(48,'Measure Theory','Donald L. COHN',NULL,NULL,NULL,'Birkhäuser',NULL,NULL),
(80,'Representation theory','William FULTON; Joe HARRIS',NULL,NULL,NULL,'Springer',NULL,NULL),
(93,'Percolation','Geoffrey GRIMMETT',NULL,NULL,NULL,'Springer',NULL,NULL),
(97,'Arithmetics','Marc HINDRY',NULL,NULL,NULL,'Springer',NULL,NULL),
(120,'Integral matrices','Morris NEWMAN',NULL,NULL,NULL,'Academic Press',NULL,NULL),
(131,'Polynomials','Victor V. PRASOLOV',NULL,NULL,NULL,'Springer',NULL,NULL),
(161,'Recursively enumerabl sets and degrees','Robert I. SOARE',NULL,NULL,NULL,'Springer',NULL,NULL),
(183,'Computational Complexity: A Modern Approach','Sanjeev ARORA; Boaz BARAK',NULL,NULL,NULL,'Cambridge University Press',NULL,NULL),
(186,'Term rewriting and All That','Franz BAADER; Tobias NIPKOW',NULL,NULL,NULL,'Cambridge University Press',NULL,NULL),
(1936,'Problèmes d’analyse pour l’agrégation : corrigés des sujets de 1986 à 1995','Jacques VAUTHIER; Jean-Jacques PRAT',1996,NULL,'Masson','Masson','9782225852312',NULL),
(2184,'Advanced Topics in Computational Number Theory','Henri COHEN',NULL,NULL,NULL,'Springer',NULL,NULL),
(2185,'Number Theory, vol 1','Henri COHEN',NULL,'Vol. 1',NULL,'Springer',NULL,'Vol. 1'),
(2186,'Number Theory, vol 2','Henri COHEN',NULL,'Vol. 2',NULL,'Springer',NULL,'Vol. 2'),
(3052,'Mesure et intégration','Daniel REVUZ',1997,NULL,'Hermann','Hermann',NULL,'Nouvelle édition revue et corrigée');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1181 OR (SELECT count(*) FROM book_author)<>3762 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.id=1936 AND NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE s.book_id=v.id AND b.source_filename='irems.u-paris.fr__bibliographie-pour-lagregation-de-mathematiques-annales-et-corriges.csv' AND i.raw_data->>'year'='1996')) THEN RAISE EXCEPTION 'IREMS original source missing'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,isbn=v.isbn,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'isbn'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'isbn'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.isbn IS DISTINCT FROM v.isbn OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
