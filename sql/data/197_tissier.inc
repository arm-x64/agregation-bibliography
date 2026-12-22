LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2326
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (926,2904)
 AND authors='Alain TISSIER' AND publisher='Bréal' AND replace(title,' :',':')='Mathématiques générales: exercices avec solutions'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (926,2904))
 IS DISTINCT FROM ARRAY['b47b3979-553f-43f6-9b46-acfa8eb6799a','30bac372-a449-4465-9b28-1d95e08932dc']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (926,2904))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Tissier baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,926,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Tissier 1995, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (2904);
 UPDATE book_source SET book_id=926 WHERE book_id IN (2904);
 UPDATE book_record SET publication_year=1995, edition_label='2e édition' WHERE book_id=926;
 DELETE FROM book_record WHERE book_id IN (2904);
END $$;
\ir ../diagnostics/verify_197_tissier.sql
