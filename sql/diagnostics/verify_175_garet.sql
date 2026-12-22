DO $$
DECLARE d bigint;
BEGIN
 SELECT book_id INTO STRICT d FROM book_source WHERE import_row_id='b6d1978d-4bcf-4b55-8da8-319b91cac1e2';
 IF d IN (676,2217) OR (SELECT count(*) FROM book_record)<>2344
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (1009,3023) AND survivor_book_id=676)<>2
 OR (SELECT count(*) FROM book WHERE book_id IN (676,d) AND publication_year=2019 AND edition_label='2e édition augmentée'
 AND authors='Olivier GARET; Aline KURTZMANN')<>2
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2217 AND publication_year=2011 AND edition_label IS NULL)
 OR (SELECT array_agg(book_id ORDER BY book_id) FROM book_source WHERE book_id IN (676,2217,d))
 IS DISTINCT FROM ARRAY[676,676,676,2217,2217,2217,2217,2217,d]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=676 AND copies=5 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Garet mismatch'; END IF;
 RAISE NOTICE 'Digital book %',d;
END $$;
