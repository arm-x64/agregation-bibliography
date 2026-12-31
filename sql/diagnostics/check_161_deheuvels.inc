DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2644)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2644 AND survivor_book_id=601)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=601 AND publication_year=1980 AND authors='Paul DEHEUVELS' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=601)
 IS DISTINCT FROM ARRAY['41fc1cab-189a-46b1-b78f-c4cb0fb73acc','6af133c7-c1d5-41ef-a1a9-b222f61a2253']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=601) IS DISTINCT FROM ARRAY[4]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2645 AND publication_year=1986 AND authors='Paul DEHEUVELS' AND publisher='Que-sais-je? PUF' AND title='L''intégrale')
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=2645) IS DISTINCT FROM ARRAY['c0e3413c-0673-4b32-bcf6-240d966a1d13']::uuid[]
 OR (SELECT count(*) FROM book_record)<>2353 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Deheuvels verification failed'; END IF;
END $$;
