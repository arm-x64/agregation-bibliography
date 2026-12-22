LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2340
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (749,2763)
 AND authors='Jean-Louis KRIVINE' AND publisher='PUF' AND title='Théorie axiomatique des ensembles'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (749,2763))
 IS DISTINCT FROM ARRAY['2b238cd3-b266-4862-bbcd-b4a80a89ca96','98c0aad1-bd75-442e-93b7-a558aa9de238']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (749,2763))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Krivine baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,749,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Krivine 1972, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (2763);
 UPDATE book_source SET book_id=749 WHERE book_id IN (2763);
 UPDATE book_record SET publication_year=1972, edition_label='2e édition revue et augmentée' WHERE book_id=749;
 DELETE FROM book_record WHERE book_id IN (2763);
END $$;
\ir ../diagnostics/verify_181_krivine.sql
