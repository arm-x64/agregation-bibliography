DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2699)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2699 AND survivor_book_id=669)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=669 AND publication_year=1996 AND authors='Paul A. FUHRMANN'
               AND publisher='Springer' AND isbn IS NULL AND edition_label='1re édition')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=669)
 IS DISTINCT FROM ARRAY['66275af5-14ff-47d1-9935-125026496f5e','8ceb32fe-5051-493b-b9fe-ae374b21abf3']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=669 AND location_id=1) IS DISTINCT FROM ARRAY[1]
 OR (SELECT count(*) FROM book_availability WHERE book_id=669)<>1
 OR (SELECT count(*) FROM book_record)<>2345 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Fuhrmann verification failed'; END IF;
END $$;
