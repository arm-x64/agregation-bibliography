LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2331
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (892,2871)
 AND authors='Walter RUDIN' AND publisher='Masson' AND title='Analyse réelle et complexe'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (892,2871))
 IS DISTINCT FROM ARRAY['9392552c-3397-4804-8edb-eb2abce1f741','1aae1391-f844-43e9-ac3d-79dac63e4984']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (892,2871))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Rudin baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,892,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Rudin 1980, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (2871);
 UPDATE book_source SET book_id=892 WHERE book_id IN (2871);
 UPDATE book_record SET publication_year=1980 WHERE book_id=892;
 DELETE FROM book_record WHERE book_id IN (2871);
END $$;
\ir ../diagnostics/verify_191_rudin.sql
