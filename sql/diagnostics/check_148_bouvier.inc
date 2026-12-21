DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2598)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2598 AND survivor_book_id=536)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=536 AND publication_year=1979 AND authors='Alain BOUVIER; Denis RICHARD' AND isbn='2705613838' AND edition_label='2e édition revue et corrigée')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=536)
 IS DISTINCT FROM ARRAY['c5d3104c-3c80-4674-8679-d628f7a9d356','ec599a7d-1a55-4010-921b-febb4261aebf']::uuid[]
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=536) IS DISTINCT FROM ARRAY[3]
 OR (SELECT count(*) FROM book_record)<>2363 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Bouvier verification failed'; END IF;
END $$;
