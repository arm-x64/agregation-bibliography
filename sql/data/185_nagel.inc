LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2336
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (826,2834)
 AND authors='Ernest NAGEL; James R. NEWMAN; Kurt GÖDEL; Jean-Yves GIRARD' AND publisher='Seuil' AND title='Le théorème de Gödel'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (826,2834))
 IS DISTINCT FROM ARRAY['fcfb319a-a270-446d-82d4-5f92bc9c74da','5f459820-cb04-413c-83e9-0c286b939c5c']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (826,2834))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Nagel et al. baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,826,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Nagel et al. 1989, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2834);
 UPDATE book_source SET book_id=826 WHERE book_id IN (2834);
 UPDATE book_record SET publication_year=1989, edition_label='Grand format' WHERE book_id=826;
 DELETE FROM book_record WHERE book_id IN (2834);
END $$;
\ir ../diagnostics/verify_185_nagel.sql
