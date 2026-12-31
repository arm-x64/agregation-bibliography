DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2347 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_availability)<>564
 OR (SELECT sum(copies) FROM book_availability)<>1236 OR EXISTS(TABLE dependency)
 OR (SELECT count(*) FROM book WHERE book_id IN (662,3019) AND authors='Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS'
 AND lower(title) LIKE '%oraux x-ens%analyse 1' AND publisher='Cassini')<>2
 OR (SELECT array_agg(import_row_id ORDER BY book_id,import_row_id) FROM book_source WHERE book_id IN (662,3019))
 IS DISTINCT FROM ARRAY['13d1bc9a-75ac-45d3-bd76-eccfb715c21f','afc259bd-ce2b-43cf-a0be-9eb6ba6ba3ea','e1e31408-e533-442f-ae26-34dc10a2f20c','f08b436e-d56d-4b25-9966-9cdcd83d3a02']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=662)<>1
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (662,3019))<>1
 OR NOT EXISTS(SELECT FROM book_availability WHERE book_id=662 AND copies=3 AND location_id=1)
 THEN RAISE EXCEPTION 'Analyse 1 catalog or sources changed'; END IF;
END $$;
SELECT book_id,publication_year,edition_label FROM book WHERE book_id IN (662,3019) ORDER BY book_id;
