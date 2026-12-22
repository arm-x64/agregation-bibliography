DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2348 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (651,981) AND authors='Francis FILBET'
 AND title='Analyse numérique' AND publisher='Dunod')<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id,import_row_id) FROM book_source WHERE book_id IN (651,981))
 IS DISTINCT FROM ARRAY['a882eca8-e05d-4fca-9abe-e3c47562546d','0f97eb7f-14d1-427b-9a0a-107d06ae72e4','8b02b2ff-4e56-4f04-aefe-1b1081f01fd9','c6a06085-9620-44d3-861b-911f66d2dc05','f0c2ec07-8146-442f-9a1e-1a5dba70ffc8']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=651)<>1
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (651,981))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=651 AND copies=2 AND location_id=1)
 THEN RAISE EXCEPTION 'Filbet catalog or sources changed'; END IF;
END $$;
SELECT book_id,publication_year,edition_label FROM book WHERE book_id IN (651,981) ORDER BY book_id;
