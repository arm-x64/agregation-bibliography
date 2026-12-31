LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2325
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (937,2913)
 AND authors='Jacques VAUTHIER; Jean-Jacques PRAT' AND publisher='Masson' AND replace(title,chr(39),'’')='Cours d’Analyse Mathématique de l’Agrégation'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (937,2913))
 IS DISTINCT FROM ARRAY['850bb09a-98a8-4fe6-af24-523ca0a1ac88','d236bea5-808b-47d3-aff4-99372db87645']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (937,2913))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Vauthier et Prat baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,937,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Vauthier et Prat 1994, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2913);
 UPDATE book_source SET book_id=937 WHERE book_id IN (2913);
 UPDATE book_record SET publication_year=1994, edition_label='2e édition' WHERE book_id=937;
 DELETE FROM book_record WHERE book_id IN (2913);
END $$;
\ir ../diagnostics/verify_199_vauthier.sql
