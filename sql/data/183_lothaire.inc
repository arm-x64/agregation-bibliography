LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2338
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (785,2795)
 AND authors='M. Lothaire' AND publisher='Cambridge' AND title='Algebraic combinatorics on words'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (785,2795))
 IS DISTINCT FROM ARRAY['1fb69f9e-7754-4139-943d-ef4d07f8fa57','cfff5383-eec8-41c7-b14c-cd0394913787']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (785,2795))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Lothaire baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,785,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Lothaire 2002, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2795);
 UPDATE book_source SET book_id=785 WHERE book_id IN (2795);
 UPDATE book_record SET publication_year=2002, edition_label='Relié' WHERE book_id=785;
 DELETE FROM book_record WHERE book_id IN (2795);
END $$;
\ir ../diagnostics/verify_183_lothaire.sql
