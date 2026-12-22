LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2342
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (688,2711)
 AND authors='Gene H. GOLUB; Charles F. VAN LOAN' AND publisher='Wiley' AND title='Matrix computations'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (688,2711))
 IS DISTINCT FROM ARRAY['821a4c88-0f20-4ae4-ae4d-8ed7d2f2932b','231b85b1-5e4e-4cd1-a645-7c5682bab840']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (688,2711))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Golub et Van Loan baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,688,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Golub et Van Loan 1996, décision utilisateur, année ISBN du jury interne 2020.'
 FROM book_record r WHERE r.book_id IN (2711);
 UPDATE book_source SET book_id=688 WHERE book_id IN (2711);
 UPDATE book_record SET publication_year=1996 WHERE book_id=688;
 DELETE FROM book_record WHERE book_id IN (2711);
END $$;
\ir ../diagnostics/verify_177_golub.sql
