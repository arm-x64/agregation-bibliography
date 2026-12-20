DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2551)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2551 AND survivor_book_id=467)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=467 AND publisher='Dunod' AND publication_year=1993 AND isbn='9782100014712')
 OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=467)
  IS DISTINCT FROM ARRAY[32,268,362]::bigint[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=467)
  IS DISTINCT FROM ARRAY['47069b2e-988a-4e38-a7df-815f932fbd40','5f551c93-388a-48c5-ac44-de76f5fbf7fd']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=467) IS DISTINCT FROM 9::bigint
 OR (SELECT count(*) FROM book_record)<>2386
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 126_arnaudies_exercices_analyse'; END IF;
END $$;
