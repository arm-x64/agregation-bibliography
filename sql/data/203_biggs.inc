LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2322
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1031,2589)
 AND authors='Norman L. BIGGS' AND publisher='Oxford Science Publications' AND lower(title)='discrete mathematics'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (1031,2589))
 IS DISTINCT FROM ARRAY['bee654f4-842c-4feb-bc7b-b88dda5833f8','7b077db9-9f74-4a3c-bf6c-858f78b6b43f']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1031,2589))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Biggs baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1031,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Biggs 2002, décision utilisateur, option C.'
 FROM book_record r WHERE r.book_id IN (2589);
 UPDATE book_source SET book_id=1031 WHERE book_id IN (2589);
 UPDATE book_record SET publication_year=2002, edition_label='2e édition' WHERE book_id=1031;
 DELETE FROM book_record WHERE book_id IN (2589);
END $$;
\ir ../diagnostics/verify_203_biggs.sql
