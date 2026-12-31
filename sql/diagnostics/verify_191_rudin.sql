DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2330 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2871))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2871) AND survivor_book_id=892)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=892 AND publication_year=1980 AND authors='Walter RUDIN' AND publisher='Masson' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id DESC) FROM book_source WHERE book_id=892)
 IS DISTINCT FROM ARRAY['9392552c-3397-4804-8edb-eb2abce1f741','1aae1391-f844-43e9-ac3d-79dac63e4984']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=892 AND copies=2 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Rudin mismatch'; END IF;
END $$;
