-- Read-only guard for the published archive. Compare all 23 fingerprints too.
BEGIN READ ONLY;
SET LOCAL search_path = pg_catalog, public;
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2310
 OR (SELECT count(*) FROM book) <> 2310
 OR (SELECT count(*) FROM import_row) <> 3082
 OR (SELECT count(*) FROM book_source) <> 3211
 OR (SELECT count(*) FROM book_availability) <> 564
 OR (SELECT sum(copies) FROM book_availability) IS DISTINCT FROM 1236
 OR (SELECT count(*) FROM authors) <> 1203
 OR (SELECT count(*) FROM book_author) <> 3865
 THEN RAISE EXCEPTION 'Unexpected PostgreSQL version or catalogue totals at step 325'; END IF;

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
 THEN RAISE EXCEPTION 'Unexpected step 325 graph or inactive cycle protection'; END IF;
END $$;
COMMIT;
