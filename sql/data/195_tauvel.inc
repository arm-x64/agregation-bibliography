LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE expected_stock ON COMMIT DROP AS TABLE book_availability;
CREATE TEMP TABLE expected_sources ON COMMIT DROP AS TABLE book_source;
CREATE TEMP TABLE raw_before ON COMMIT DROP AS SELECT to_jsonb(i) AS row_data FROM import_row i;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2328
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (2896,2505)
 AND authors='Patrice TAUVEL' AND publisher='Masson'
 AND lower(replace(title,'’',''''))='mathématiques générales pour l''agrégation'
 AND isbn IS NULL AND (edition_label IS NULL OR book_id=2505)) IS DISTINCT FROM ARRAY[1995,NULL]::int[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (2896,2505))<>0
 OR (SELECT array_agg(import_row_id) FROM book_source WHERE book_id=2896)
 IS DISTINCT FROM ARRAY['fe908e9b-b6be-4e3a-b4e6-37cb3c1c0521']::uuid[]
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Tauvel baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,2505,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Décision utilisateur, 1995. Aucun stock à transférer.'
 FROM book_record r WHERE r.book_id=2896;
 UPDATE expected_sources SET book_id=2505 WHERE book_id=2896;
 UPDATE book_source SET book_id=2505 WHERE book_id=2896;
 DELETE FROM book_record WHERE book_id=2896;
 IF EXISTS(TABLE expected_stock EXCEPT ALL TABLE book_availability)
 OR EXISTS(TABLE expected_sources EXCEPT ALL TABLE book_source)
 OR EXISTS(TABLE raw_before EXCEPT ALL SELECT to_jsonb(i) FROM import_row i)
 THEN RAISE EXCEPTION 'Unexpected inventory or citation change'; END IF;
END $$;
\ir ../diagnostics/verify_195_tauvel.sql
