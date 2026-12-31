LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2314
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1085,2922)
 AND authors='Edmund T. WHITTAKER; George N. WATSON' AND publisher='Cambridge' AND lower(title)='a course of modern analysis'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (1085,2922))
 IS DISTINCT FROM ARRAY['18f82328-5d90-45f2-a40f-9938f553a02b','92b32f91-0803-4c41-9599-355110a8bd02']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1085,2922))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Whittaker et Watson baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1085,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Whittaker et Watson 1996, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2922);
 UPDATE book_source SET book_id=1085 WHERE book_id IN (2922);
 UPDATE book_record SET publication_year=1996, edition_label='4e édition' WHERE book_id=1085;
 DELETE FROM book_record WHERE book_id IN (2922);
END $$;
\ir ../diagnostics/verify_210_whittaker.sql
