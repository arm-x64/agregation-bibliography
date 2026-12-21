LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2344
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (687,2434,2707)
 AND authors='Roger GODEMENT' AND publisher='Hermann' AND lower(replace(title,'’',''''))='cours d''algèbre'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,1966,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (687,2434,2707))
 IS DISTINCT FROM ARRAY['51b6c3aa-6f81-4bfa-9997-8ee2654e0c3c','7c646428-85db-4473-b9a0-8f4ea29f4573','9ad388d8-656b-45e5-8215-d0b56dc6d182']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (687,2434,2707))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Godement baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,687,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Godement 1966, décision utilisateur A.'
 FROM book_record r WHERE r.book_id IN (2434,2707);
 UPDATE book_source SET book_id=687 WHERE book_id IN (2434,2707);
 UPDATE book_record SET publication_year=1966 WHERE book_id=687;
 DELETE FROM book_record WHERE book_id IN (2434,2707);
END $$;
\ir ../diagnostics/verify_176_godement.sql
