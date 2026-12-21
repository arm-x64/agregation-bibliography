DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2613)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2613 AND survivor_book_id=558)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=558 AND publication_year=1997 AND authors='Henri CARTAN' AND isbn='9782705652159')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=3008 AND publication_year=1961 AND authors='Henri CARTAN')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=558)
 IS DISTINCT FROM ARRAY['363c884b-3ce2-4fe0-935a-09eba83ebb74','563a3c62-a0ee-443d-9c2f-6e00ddfd5853']::uuid[]
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=3008)
 IS DISTINCT FROM ARRAY['2e38c5a8-3ba3-4e2b-bfc5-cfa94fe8633a']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=558) IS DISTINCT FROM ARRAY[6]
 OR (SELECT count(*) FROM book_record)<>2359 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Cartan verification failed'; END IF;
END $$;
