DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2639)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2639 AND survivor_book_id=596)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=596 AND publication_year=1970 AND authors='Didier DACUNHA-CASTELLE; Daniel REVUZ; Michel SCHREIBER' AND isbn IS NULL AND edition_label='2e édition revue et augmentée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=596)
 IS DISTINCT FROM ARRAY['1e6a7b03-dacf-40d4-99d5-a57e4bc7df7d','d8af8e59-7bf9-41cc-9e4d-ff185e7d5ffb']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=596) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_record)<>2354 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Dacunha verification failed'; END IF;
END $$;
