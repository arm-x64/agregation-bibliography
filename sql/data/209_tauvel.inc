LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE old1632 ON COMMIT DROP AS SELECT * FROM book WHERE book_id=1632;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2315
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1082,2898)
 AND authors='Patrice TAUVEL' AND publisher='Dunod' AND lower(title)='cours de géométrie'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[2000,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id, import_row_id DESC) FROM book_source WHERE book_id IN (1082,2898))
 IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','852b05ee-88e1-40e4-adbb-a9338cb9fb03','c8cd9266-ae75-44ea-a168-c8d28b1f83c5']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1082,2898))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Tauvel baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1082,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Tauvel 2000, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2898);
 UPDATE book_source SET book_id=1082 WHERE book_id IN (2898);
 DELETE FROM book_record WHERE book_id IN (2898);
 IF EXISTS(TABLE old1632 EXCEPT SELECT * FROM book WHERE book_id=1632) THEN RAISE EXCEPTION '1632 changed'; END IF;
END $$;
\ir ../diagnostics/verify_209_tauvel.sql
