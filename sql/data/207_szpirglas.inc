LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2317
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1080,2895)
 AND authors='Aviva SZPIRGLAS' AND publisher='Cassini' AND replace(lower(title),chr(39),'’')='exercices d’algèbre'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (1080,2895))
 IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','b00295a9-a7c3-43c6-8db5-37410ee4808e']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1080,2895))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Szpirglas baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1080,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Szpirglas 2001, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2895);
 UPDATE book_source SET book_id=1080 WHERE book_id IN (2895);
 UPDATE book_record SET publication_year=2001, edition_label='1re édition' WHERE book_id=1080;
 DELETE FROM book_record WHERE book_id IN (2895);
END $$;
\ir ../diagnostics/verify_207_szpirglas.sql
