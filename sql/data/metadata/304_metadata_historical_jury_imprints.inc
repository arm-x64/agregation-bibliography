CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(462,'Number Theory','George E. ANDREWS',NULL,NULL,'Dover',1994,NULL),
(497,'Advanced mathematical methods for scientists and engineers','Carl BENDER; Steven ORSZAG',NULL,NULL,'Mc Graw Hill',1978,NULL),
(502,'Modélisation stochastique et simulation','Bernard BERCU; Djalil CHAFAÏ',NULL,NULL,'Dunod',2007,NULL),
(608,'Large deviations techniques and applications','Amir DEMBO; Ofer ZEITOUNI',NULL,NULL,'Springer',1998,NULL),
(1555,'Analytic Combinatorics','Philippe FLAJOLET; Robert SEDGEWICK',NULL,NULL,'Cambridge University Press',2009,NULL),
(1775,'Analytic Combinatorics','Philippe FLAJOLET; Robert SEDGEWICK',NULL,NULL,'Cambridge University Press',2009,NULL),
(2544,'Number Theory','George E. ANDREWS',NULL,NULL,'Dover Publications',1994,NULL),
(2578,'Advanced mathematical methods for scientists and engineers','Carl BENDER; Steven ORSZAG',NULL,NULL,'Mac Graw Hill',1978,NULL),
(2885,'Algorithmes en Java','Robert SEDGEWICK',NULL,NULL,'Pearson Education',2004,NULL);
\ir shared/snapshot_books.inc
\ir shared/check_jury_296.inc
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,edition_label=CASE WHEN v.id=608 THEN '2nd edition' WHEN v.id=2885 THEN '3e édition' ELSE v.old_edition END FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.edition_label IS DISTINCT FROM (CASE WHEN v.id=608 THEN '2nd edition' WHEN v.id=2885 THEN '3e édition' ELSE v.old_edition END)) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
