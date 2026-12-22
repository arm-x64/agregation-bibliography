DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2326 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2903))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2903) AND survivor_book_id=925)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=925 AND publication_year=2001 AND authors='Claude TISSERON' AND publisher='Hermann' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=925)
 IS DISTINCT FROM ARRAY['8f0c42bf-3dcb-4439-994d-6e010156755b','ea35e3fa-4462-4ac9-8a08-a25995a2b1a3']::uuid[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2508 AND publication_year=1983)
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=2508) IS DISTINCT FROM ARRAY['ba7d10f8-56cb-4771-aae1-02c5ee112d42']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=925 AND copies=1 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Tisseron mismatch'; END IF;
END $$;
