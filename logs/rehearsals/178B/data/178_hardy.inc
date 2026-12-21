LOCK TABLE book_record IN ACCESS EXCLUSIVE MODE;
LOCK TABLE book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR (SELECT count(*) FROM book_record)<>2341
 OR (SELECT array_agg(publication_year ORDER BY book_id) FROM book WHERE book_id IN (714,2736)
 AND authors='Godfrey Harold HARDY; Edward Maitland WRIGHT' AND publisher='Oxford' AND title='An introduction to the theory of numbers'
 AND isbn IS NULL AND edition_label IS NULL) IS DISTINCT FROM ARRAY[NULL,NULL]::int[]
 OR (SELECT array_agg(import_row_id ORDER BY book_id) FROM book_source WHERE book_id IN (714,2736))
 IS DISTINCT FROM ARRAY['7e1459c2-a626-4ea7-99c6-8c89e92a3266','672a04fd-c353-427f-80d3-dcf8ede70cfa']::uuid[]
 OR (SELECT count(*) FROM book_availability WHERE book_id IN (714,2736))<>1
 OR EXISTS(TABLE dependency) THEN RAISE EXCEPTION 'Unexpected Hardy et Wright baseline'; END IF;
 INSERT INTO editorial_book_merge_archive
 SELECT r.book_id,714,to_jsonb(r),
 (SELECT jsonb_agg(to_jsonb(a) ORDER BY position) FROM book_author a WHERE a.book_id=r.book_id),
 (SELECT jsonb_agg(to_jsonb(s) ORDER BY import_row_id) FROM book_source s WHERE s.book_id=r.book_id),
 'Hardy et Wright 2008, décision utilisateur, option B, 6e édition.'
 FROM book_record r WHERE r.book_id IN (2736);
 UPDATE book_source SET book_id=714 WHERE book_id IN (2736);
 UPDATE book_record SET publication_year=2008, edition_label='6e édition' WHERE book_id=714;
 DELETE FROM book_record WHERE book_id IN (2736);
END $$;
\ir ../diagnostics/verify_178_hardy.sql
