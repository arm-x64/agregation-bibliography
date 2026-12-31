DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2658)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2658 AND survivor_book_id=616)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=616 AND publication_year=1992 AND authors='Jean DIEUDONNÉ' AND isbn IS NULL AND edition_label IS NULL AND subject='Analysis')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=616)
 IS DISTINCT FROM ARRAY['5ce7538c-49ec-4b5e-888a-1333f704a498','76378150-3cf9-457a-b94b-85cfb947e445','9fbb188b-25ce-488f-a701-073d720d96ba','d70cb1db-1eee-472a-87ef-a82d36486966','eb26c39a-2a9b-43e1-a795-5fbdf10c322c','fc0184bd-a48d-42c1-adbd-5b2cc0315454']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=616) IS DISTINCT FROM ARRAY[2]
 OR (SELECT count(*) FROM book_record)<>2350 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Dieudonne verification failed'; END IF;
END $$;
