DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2621)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2621 AND survivor_book_id=579)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=579 AND authors='Gustave CHOQUET'
  AND publisher='Hermann' AND publication_year=1964 AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=579)
  IS DISTINCT FROM ARRAY['aa715264-53af-42ec-8add-a6c8868ea55f','ee91ce50-5dca-41d0-a862-9e8b4e353d35']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=579) IS DISTINCT FROM 4::bigint
 OR (SELECT count(*) FROM book_record)<>2393
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 119_choquet_enseignement'; END IF;
END $$;
