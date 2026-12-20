DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2916)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2916 AND survivor_book_id=943)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=943 AND authors='André WARUSFEL'
  AND publication_year=1971 AND isbn IS NULL)
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=943)
  IS DISTINCT FROM ARRAY['136fb544-3498-4737-988a-00602d79ebf3','86a99cf5-7dad-4721-8cb6-7188b74bcfaa']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=943) IS DISTINCT FROM 2::bigint
 OR (SELECT count(*) FROM book_record)<>2397
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 115_warusfel'; END IF;
END $$;
