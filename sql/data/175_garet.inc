LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
DECLARE digital bigint;
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2345
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (676,1009,2217,3023)
 AND authors='Olivier GARET; Aline KURTZMANN' AND publisher IN ('Ellipses','Éditions Ellipses')
 AND replace(title,'’','''')='De l''intégration aux probabilités' AND isbn IS NULL)
 IS DISTINCT FROM ARRAY[NULL,2019,2011,2019]
 OR (SELECT array_agg(book_id ORDER BY import_row_id) FROM book_source WHERE book_id IN (676,1009,2217,3023))
 IS DISTINCT FROM ARRAY[2217,2217,2217,2217,2217,1009,676,2217,3023]::bigint[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (676,1009,2217,3023))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Garet baseline'; END IF;
 SELECT greatest(pg_sequence_last_value(pg_get_serial_sequence('book_record','book_id')::regclass),
 max(book_id),(SELECT max(retired_book_id) FROM editorial_book_merge_archive))+1 INTO digital FROM book_record;
 EXECUTE format('ALTER TABLE book_record ALTER COLUMN book_id RESTART WITH %s',digital+1);
 INSERT INTO book_record(book_id,title,publisher,publication_year,edition_label,notes) OVERRIDING SYSTEM VALUE
 SELECT digital,title,publisher,2019,'2e édition augmentée','Jury 2026, section 5.2, version numérique.' FROM book_record WHERE book_id=2217;
 INSERT INTO book_author(book_id,author_id,position) SELECT digital,author_id,position FROM book_author WHERE book_id=2217;
 UPDATE book_source SET book_id=digital WHERE book_id=2217 AND import_row_id='b6d1978d-4bcf-4b55-8da8-319b91cac1e2';
 UPDATE book_record SET edition_label=NULL WHERE book_id=2217;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,676,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Garet et Kurtzmann, papier 2019, décision utilisateur A.'
 FROM book_record r WHERE r.book_id IN (1009,3023);
 UPDATE book_source SET book_id=676 WHERE book_id IN (1009,3023);
 UPDATE book_record SET publication_year=2019,edition_label='2e édition augmentée' WHERE book_id=676;
 DELETE FROM book_record WHERE book_id IN (1009,3023);
END $$;
\ir ../diagnostics/verify_175_garet.sql
