LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2341
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (735,2752)
 AND authors='Jean-Pierre KAHANE; Pierre Gilles LEMARIÉ-RIEUSSET' AND publisher='Cassini' AND title='Séries de Fourier et ondelettes'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (735,2752))
 IS DISTINCT FROM ARRAY['cca4fca8-faab-43c8-80c3-b6812587d072','95546b5e-62cf-48f7-ba53-519d168824ce']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (735,2752))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Kahane et Lemarié-Rieusset baseline'; END IF;
 UPDATE book_record SET publication_year=2016, edition_label='2e édition' WHERE book_id=735;
 UPDATE book_record SET publication_year=1998, edition_label='1re édition' WHERE book_id=2752;
END $$;
\ir ../diagnostics/verify_179_kahane.sql
