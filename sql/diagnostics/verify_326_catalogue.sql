-- Read-only guard for the published archive. Compare all 23 fingerprints too.
BEGIN READ ONLY;
SET LOCAL search_path = pg_catalog, public;
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2316
 OR (SELECT count(*) FROM book) <> 2316
 OR (SELECT count(*) FROM import_row) <> 3088
 OR (SELECT count(*) FROM book_source) <> 3217
 OR (SELECT count(*) FROM book_availability) <> 564
 OR (SELECT sum(copies) FROM book_availability) IS DISTINCT FROM 1236
 OR (SELECT count(*) FROM authors) <> 1214
 OR (SELECT count(*) FROM book_author) <> 3876
 OR (SELECT count(*) FROM import_batch) <> 44
 OR (SELECT count(*) FROM book_source JOIN import_row USING(import_row_id)
     JOIN import_batch USING(batch_id) JOIN book USING(book_id)
     WHERE source_filename='ouvrages-candidats-325.csv' AND raw_data->>'confiance_oeuvre'='Forte'
     AND raw_data->>'isbn_13'=isbn AND book_id BETWEEN 3205 AND 3210) <> 6
 THEN RAISE EXCEPTION 'Unexpected PostgreSQL version or catalogue totals at step 326'; END IF;

 IF (SELECT count(*) FROM dependency) <> 24
 OR (SELECT count(*) FROM dependency WHERE kind='ESSENTIAL') <> 8
 OR (SELECT count(*) FROM dependency WHERE kind='RECOMMENDED') <> 16
 OR (SELECT count(*) FROM book_closure) <> 68
 OR EXISTS (SELECT FROM book_closure WHERE book_id=prerequisite_id)
 OR (SELECT max(depth) FROM book_graph_stats) IS DISTINCT FROM 6
 OR NOT EXISTS (
    SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
    AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 )
 THEN RAISE EXCEPTION 'Unexpected step 326 graph or inactive cycle protection'; END IF;
END $$;
COMMIT;
