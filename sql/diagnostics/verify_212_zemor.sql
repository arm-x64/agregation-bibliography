DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2311 OR EXISTS(SELECT FROM book_record WHERE book_id IN (2928))
 OR (SELECT count(*) FROM editorial_book_merge_archive WHERE retired_book_id IN (2928) AND survivor_book_id=1535)<>1
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1535 AND lower(title)='cours de cryptographie' AND publication_year=2000 AND authors='Gilles ZÉMOR' AND publisher='Cassini' AND isbn IS NULL AND edition_label IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1535)
 IS DISTINCT FROM ARRAY['061c9508-ec48-4e6d-887b-f428fc6c6018','a5e76aee-6256-4ce5-af5c-af5466a0874c','b712cd85-5974-4691-9d83-137592dd0003','ba686f3d-588f-4269-8950-b8e6167a72c6','e99604e5-3077-44db-8cf7-99d2e49cdfca']::uuid[]
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=1535 AND copies=3 AND location_id=1)
 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM import_row)<>3082
 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT sum(copies) FROM book_availability)<>1236
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Zémor mismatch'; END IF;
END $$;
