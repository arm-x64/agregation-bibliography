LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2334
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (833,2839)
 AND authors='John OPREA' AND lower(publisher)='prentice hall' AND lower(title)='differential geometry'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (833,2839))
 IS DISTINCT FROM ARRAY['f8916ab6-90c6-4e33-8a83-8c3333e55f74','52c5ee35-2265-4838-b6a2-a5334292eb2f']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (833,2839))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Oprea baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,833,to_jsonb(r),
 coalesce((SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),'[]'::jsonb),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Oprea 1997, décision utilisateur, option A.'
 FROM book_record r WHERE r.book_id IN (2839);
 UPDATE book_source SET book_id=833 WHERE book_id IN (2839);
 UPDATE book_record SET title='Differential Geometry and Its Applications', publication_year=1997, edition_label='1re édition' WHERE book_id=833;
 DELETE FROM book_record WHERE book_id IN (2839);
END $$;
\ir ../diagnostics/verify_187_oprea.sql
