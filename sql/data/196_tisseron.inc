LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
CREATE TEMP TABLE old2508 ON COMMIT DROP AS SELECT * FROM book WHERE book_id=2508;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2327
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (925,2903)
 AND authors='Claude TISSERON' AND publisher='Hermann' AND title='Géométries affine, projective et euclidienne'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (925,2903))
 IS DISTINCT FROM ARRAY['8f0c42bf-3dcb-4439-994d-6e010156755b','ea35e3fa-4462-4ac9-8a08-a25995a2b1a3']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (925,2903))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Tisseron baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,925,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Tisseron 2001, décision utilisateur, option B.'
 FROM book_record r WHERE r.book_id IN (2903);
 UPDATE book_source SET book_id=925 WHERE book_id IN (2903);
 UPDATE book_record SET publication_year=2001 WHERE book_id=925;
 DELETE FROM book_record WHERE book_id IN (2903);
 IF EXISTS(TABLE old2508 EXCEPT SELECT * FROM book WHERE book_id=2508) THEN RAISE EXCEPTION '2508 changed'; END IF;
END $$;
\ir ../diagnostics/verify_196_tisseron.sql
