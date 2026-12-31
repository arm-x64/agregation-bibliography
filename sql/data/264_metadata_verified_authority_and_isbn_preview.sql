BEGIN;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3739 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=2401 AND title='Les maths pour l''agreg : Cours complet et synthétique' AND authors='Christophe ANTONINI; Pierre BORGNAT; Annie CHÂTEAU; Édouard LEBEAU; Olivier TEYTAUD' AND publisher='Dunod' AND publication_year=2007 AND isbn IS NULL AND edition_label IS NULL) THEN RAISE EXCEPTION '2401 precondition mismatch'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=2512 AND title='Analyse fonctionnelle : Théorie et applications' AND authors='Jean-Jacques VIENNE' AND publisher='Dunod' AND publication_year=2005 AND isbn IS NULL AND edition_label IS NULL) THEN RAISE EXCEPTION '2512 precondition mismatch'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=3007 AND title='Analyse fonctionnelle : Théorie et applications' AND authors='Haïm BRÉZIS' AND publisher='Dunod' AND publication_year=2005 AND isbn='9782100493364' AND edition_label='Nouvelle présentation') THEN RAISE EXCEPTION '3007 witness mismatch'; END IF;
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=148 AND first_name='Haïm' AND last_name='BRÉZIS' AND suffix IS NULL) OR NOT EXISTS(SELECT FROM authors WHERE author_id=969 AND first_name='Jean-Jacques' AND last_name='VIENNE' AND suffix IS NULL) OR (SELECT count(*) FROM book_author WHERE book_id=2512)<>1 OR NOT EXISTS(SELECT FROM book_author WHERE book_id=2512 AND author_id=969 AND position=1) OR NOT EXISTS(SELECT FROM book_author WHERE book_id=3007 AND author_id=148 AND position=1) THEN RAISE EXCEPTION 'Author identity mismatch'; END IF;
 IF (SELECT count(*) FROM book_author WHERE book_id=2401)<>5 OR EXISTS(SELECT author_id FROM book_author WHERE book_id=2401 EXCEPT SELECT author_id FROM book_author WHERE book_id=924) OR EXISTS(SELECT author_id FROM book_author WHERE book_id=924 EXCEPT SELECT author_id FROM book_author WHERE book_id=2401) THEN RAISE EXCEPTION 'Teytaud roster mismatch'; END IF;
 IF EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE s.book_id=2401 AND b.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') THEN RAISE EXCEPTION 'Digital source must be investigated'; END IF;
 IF EXISTS(SELECT FROM book_record b WHERE b.book_id<>2401 AND ((length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)='210051032') OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)='978210051032'))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF (SELECT sum(substring('9782100510320' FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0 THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record SET isbn='9782100510320' WHERE book_id=2401;
UPDATE book_record SET edition_label='Nouvelle présentation' WHERE book_id=2512;
UPDATE book_author SET author_id=148 WHERE book_id=2512 AND author_id=969 AND position=1;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (CASE WHEN s.book_id=2401 THEN to_jsonb(s)-'isbn' WHEN s.book_id=2512 THEN to_jsonb(s)-'edition_label' ELSE to_jsonb(s) END) IS DISTINCT FROM (CASE WHEN b.book_id=2401 THEN to_jsonb(b)-'isbn' WHEN b.book_id=2512 THEN to_jsonb(b)-'edition_label' ELSE to_jsonb(b) END)) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=2401 AND isbn='9782100510320') OR NOT EXISTS(SELECT FROM book WHERE book_id=2512 AND authors='Haïm BRÉZIS' AND edition_label='Nouvelle présentation' AND isbn IS NULL) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3739 OR EXISTS(SELECT * FROM old_credits WHERE book_id<>2512 EXCEPT SELECT * FROM book_author WHERE book_id<>2512) OR EXISTS(SELECT * FROM book_author WHERE book_id<>2512 EXCEPT SELECT * FROM old_credits WHERE book_id<>2512) OR (SELECT count(*) FROM book_author WHERE book_id=2512)<>1 OR NOT EXISTS(SELECT FROM book_author WHERE book_id=2512 AND author_id=148 AND position=1) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (924,2401,2512,3007) ORDER BY book_id;
ROLLBACK;
