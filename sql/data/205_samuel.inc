LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2320
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1067,2496,2875)
 AND authors='Pierre SAMUEL' AND publisher='Hermann' AND lower(title)='théorie algébrique des nombres'
 AND isbn IS NULL AND edition_label IS NOT DISTINCT FROM CASE WHEN book_id=2496 THEN '2e édition' END) IS DISTINCT FROM ARRAY[NULL,1971,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id, import_row_id) FROM book_source WHERE book_id IN (1067,2496,2875))
 IS DISTINCT FROM ARRAY['8e5e31b3-f372-4dc6-a83d-82c4be1b3096','d77ffe94-9f91-41bb-8ae3-cd44c89c888b','249d6917-e91d-4e73-a540-cfe7c3eec986','64c178d2-1c7f-402b-a7f3-81974d8a70ce','7c7d7ea6-e8bc-4bd5-8c16-bd70df57c606','c160acea-c6b3-41cd-bd4e-1064c41324f7','2d36b179-47d6-4fac-bf8e-e92c8e98ccf8']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1067,2496,2875))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Samuel baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1067,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Samuel 1971, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2496,2875);
 UPDATE book_source SET book_id=1067 WHERE book_id IN (2496,2875);
 UPDATE book_record SET publication_year=1971, edition_label='2e édition' WHERE book_id=1067;
 DELETE FROM book_record WHERE book_id IN (2496,2875);
END $$;
\ir ../diagnostics/verify_205_samuel.sql
