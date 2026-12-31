BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,new_year int,new_edition text,new_title text,added_note text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(159,'Matrices (2ème édition anglaise)','Denis SERRE',NULL,'Springer',2010,'2nd edition',NULL,NULL),
(171,'Analyse mathématique','Frédéric TESTARD',NULL,'Calvage & Mounet',2012,NULL,NULL,NULL),
(2066,'Analyse de l''implicite','Frédéric TESTARD','Calvage & Mounet','Calvage & Mounet',2012,NULL,NULL,NULL),
(2941,'Analyse mathématique : la maîtrise de l''implicite','Frédéric TESTARD','Calvage & Mounet','Calvage & Mounet',2012,NULL,NULL,NULL),
(232,'New NP-hard and NP-complete polynomial and integer divisibility','David A. PLAISTED',NULL,NULL,1984,NULL,'New NP-hard and NP-complete polynomial and integer divisibility problems','Article, Theoretical Computer Science 31 (1–2), 125–138 (1984), DOI 10.1016/0304-3975(84)90130-0. Original short citation retained; no ISBN or book publisher inferred.'),
(233,'Backtrack: An O(1) expected time algorithm for the graph coloring problem','Herbert S. WILF',NULL,NULL,1984,NULL,NULL,'Article, Information Processing Letters 18 (3), 119–121 (1984), DOI 10.1016/0020-0190(84)90013-9. No ISBN or book publisher inferred.');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,publisher=v.new_pub,edition_label=v.new_edition,title=coalesce(v.new_title,b.title),notes=CASE WHEN v.added_note IS NULL THEN b.notes ELSE concat_ws(E'\n',b.notes,v.added_note) END FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'publisher'-'edition_label'-'title'-'notes') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'publisher'-'edition_label'-'title'-'notes') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id JOIN old_books s ON s.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.publisher IS DISTINCT FROM v.new_pub OR b.edition_label IS DISTINCT FROM v.new_edition OR b.title IS DISTINCT FROM coalesce(v.new_title,s.title) OR b.notes IS DISTINCT FROM (CASE WHEN v.added_note IS NULL THEN s.notes ELSE concat_ws(E'\n',s.notes,v.added_note) END)) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
