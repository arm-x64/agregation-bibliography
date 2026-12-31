LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2316
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1082,1531)
 AND authors='Patrice TAUVEL' AND publisher='Dunod' AND lower(title)='cours de géométrie'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,2000]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (1082,1531))
 IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','852b05ee-88e1-40e4-adbb-a9338cb9fb03']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1082,1531))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Tauvel baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1082,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Tauvel 2000, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (1531);
 UPDATE book_source SET book_id=1082 WHERE book_id IN (1531);
 UPDATE book_record SET publication_year=2000 WHERE book_id=1082;
 DELETE FROM book_record WHERE book_id IN (1531);
END $$;
\ir ../diagnostics/verify_208_tauvel.sql
