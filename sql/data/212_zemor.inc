LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2312
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1535,2928)
 AND authors='Gilles ZÉMOR' AND publisher='Cassini' AND lower(title)='cours de cryptographie'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[2017,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id, import_row_id) FROM book_source WHERE book_id IN (1535,2928))
 IS DISTINCT FROM ARRAY['061c9508-ec48-4e6d-887b-f428fc6c6018','a5e76aee-6256-4ce5-af5c-af5466a0874c','ba686f3d-588f-4269-8950-b8e6167a72c6','e99604e5-3077-44db-8cf7-99d2e49cdfca','b712cd85-5974-4691-9d83-137592dd0003']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1535,2928))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Zémor baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1535,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Zémor 2000, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2928);
 UPDATE book_source SET book_id=1535 WHERE book_id IN (2928);
 UPDATE book_record SET publication_year=2000 WHERE book_id=1535;
 DELETE FROM book_record WHERE book_id IN (2928);
END $$;
\ir ../diagnostics/verify_212_zemor.sql
