DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2625)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2625 AND survivor_book_id=581)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=581 AND publisher='Masson' AND publication_year=1982 AND isbn='9782225688935')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=581)
  IS DISTINCT FROM ARRAY[202]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=581)
  IS DISTINCT FROM ARRAY['b2598524-cd75-4e5b-85ae-cdd0b78bdbff','c50aeb5d-e41a-41f1-97c3-8d768e98e11c']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=581) IS DISTINCT FROM 2::bigint
 OR (SELECT count(*) FROM book_record)<>2382
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 128_ciarlet_introduction'; END IF;
END $$;
