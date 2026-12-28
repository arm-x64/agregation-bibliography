CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM author_review v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM expected_credits;
UPDATE book_record b SET publisher=v.new_publisher,publication_year=v.new_year,edition_label=v.new_edition FROM field_review v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS
 (SELECT FROM before_books s FULL JOIN book_record b USING(book_id)
 WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label')
 OR (NOT EXISTS (SELECT FROM field_review v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b)))
 THEN RAISE EXCEPTION 'Unexpected change to catalogue'; END IF;
 IF EXISTS (SELECT FROM field_review v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_publisher OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition)
 THEN RAISE EXCEPTION 'Metadata not applied'; END IF;
 IF EXISTS (SELECT * FROM before_credits EXCEPT SELECT * FROM book_author) OR
    EXISTS (SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM before_credits UNION ALL SELECT book_id,author_id,position FROM expected_credits)) OR
    (SELECT count(*) FROM book_author)<>(SELECT count(*) FROM before_credits)+(SELECT count(*) FROM expected_credits)
 THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS (SELECT * FROM before_protected EXCEPT
 (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t))
 THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label FROM book WHERE book_id IN (SELECT id FROM author_review UNION SELECT id FROM field_review) ORDER BY book_id;
