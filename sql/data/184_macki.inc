LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2337
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (788,2798)
 AND authors='Jack MACKI; Aaron STRAUSS' AND publisher='Springer' AND lower(title)='introduction to optimal control theory'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (788,2798))
 IS DISTINCT FROM ARRAY['fd5324d1-14d7-4bd7-9fcf-da45db6fcb9d','e58a3d7c-eda8-4799-aa47-442acba8620c']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (788,2798))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Macki et Strauss baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,788,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Macki et Strauss 1982, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2798);
 UPDATE book_source SET book_id=788 WHERE book_id IN (2798);
 UPDATE book_record SET publication_year=1982, edition_label='Relié' WHERE book_id=788;
 DELETE FROM book_record WHERE book_id IN (2798);
END $$;
\ir ../diagnostics/verify_184_macki.sql
