UPDATE book_record b SET isbn=v.new_isbn FROM isbn_review v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS
 (SELECT FROM snapshot_books s FULL JOIN book_record b USING(book_id)
 WHERE (to_jsonb(s)-'isbn') IS DISTINCT FROM (to_jsonb(b)-'isbn')
 OR (NOT EXISTS (SELECT FROM isbn_review v WHERE v.id=s.book_id) AND s.isbn IS DISTINCT FROM b.isbn))
 THEN RAISE EXCEPTION 'Unexpected catalogue change'; END IF;
 IF EXISTS (SELECT FROM isbn_review v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.new_isbn)
 THEN RAISE EXCEPTION 'ISBN change did not apply'; END IF;
 IF EXISTS (
 SELECT * FROM snapshot_protected EXCEPT
 (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t)
 ) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT b.book_id,b.title,v.old_isbn,b.isbn FROM book_record b JOIN isbn_review v ON b.book_id=v.id ORDER BY b.book_id;
