LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2318
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (1071,2893)
 AND authors='Georges SKANDALIS' AND publisher='Dunod' AND lower(title)='topologie et analyse'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (1071,2893))
 IS DISTINCT FROM ARRAY['9d20dcb7-c656-4502-a225-73c4aa2e72de','768eff2b-2685-4dd2-aa8d-cc1e31901081']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (1071,2893))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Skandalis baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,1071,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Skandalis 2001, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2893);
 UPDATE book_source SET book_id=1071 WHERE book_id IN (2893);
 UPDATE book_record SET publication_year=2001 WHERE book_id=1071;
 DELETE FROM book_record WHERE book_id IN (2893);
END $$;
\ir ../diagnostics/verify_206_skandalis.sql
