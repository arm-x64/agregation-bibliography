-- Read-only guard for the published archive. Compare all 23 fingerprints too.
BEGIN READ ONLY;
SET LOCAL search_path = pg_catalog, public;
DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR (SELECT count(*) FROM book_record) <> 2320
 OR (SELECT count(*) FROM book) <> 2320
 OR (SELECT count(subject) FROM book) <> 678
 OR EXISTS (SELECT FROM dependency d JOIN book b ON b.book_id IN (d.book_id,d.prerequisite_id)
            WHERE b.subject IS NULL)
 OR (SELECT count(*) FROM import_row) <> 3092
 OR (SELECT count(*) FROM book_source) <> 3221
 OR (SELECT count(*) FROM book_availability) <> 564
 OR (SELECT sum(copies) FROM book_availability) IS DISTINCT FROM 1236
 OR (SELECT count(*) FROM authors) <> 1222
 OR (SELECT count(*) FROM book_author) <> 3884
 OR (SELECT count(*) FROM import_batch) <> 45
 OR (SELECT count(*) FROM book_source JOIN import_row USING(import_row_id)
     JOIN import_batch USING(batch_id) JOIN book USING(book_id)
     WHERE source_filename='ouvrages-candidats-325.csv' AND raw_data->>'confiance_oeuvre'='Forte'
     AND raw_data->>'isbn_13'=isbn AND book_id BETWEEN 3205 AND 3210) <> 6
 OR (SELECT count(*) FROM book_source JOIN import_row USING(import_row_id)
     JOIN import_batch USING(batch_id) JOIN book b USING(book_id)
     WHERE source_filename='editions-329.csv' AND raw_data->>'isbn_13'=isbn
       AND b.notes LIKE '%Édition non précisée%' AND book_id BETWEEN 3211 AND 3214) <> 4
 OR EXISTS (
   VALUES (3211,'Z50','9781118434413','Howard ANTON; Chris RORRES'),
          (3212,'Z58','9781111827069','Dennis G. ZILL; Warren S. WRIGHT; Michael R. CULLEN'),
          (3213,'L4','9780817643935','Tyn MYINT-U; Lokenath DEBNATH'),
          (3214,'L6','9780821868898','Mark A. PINSKY')
   EXCEPT SELECT book_id,raw_data->>'repere',isbn,authors
   FROM book JOIN book_source USING(book_id) JOIN import_row USING(import_row_id)
 )
 THEN RAISE EXCEPTION 'Unexpected PostgreSQL version or catalogue totals at step 329'; END IF;

 IF (SELECT count(*) FROM dependency) <> 32
 OR (SELECT count(*) FROM dependency WHERE kind='ESSENTIAL') <> 14
 OR (SELECT count(*) FROM dependency WHERE kind='RECOMMENDED') <> 18
 OR (SELECT count(*) FROM book_closure) <> 80
 OR EXISTS (SELECT FROM book_closure WHERE book_id=prerequisite_id)
 OR (SELECT max(depth) FROM book_graph_stats) IS DISTINCT FROM 6
 OR NOT EXISTS (
    SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
    AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 )
 THEN RAISE EXCEPTION 'Unexpected step 329 graph or inactive cycle protection'; END IF;
END $$;
COMMIT;
