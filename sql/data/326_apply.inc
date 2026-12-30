\ir 326_manifest.inc

-- Pin the reviewed state before reserving either identity range.
DO $$
BEGIN
 IF EXISTS (SELECT FROM public.import_batch i, pg_temp.batch_326 b
            WHERE i.file_checksum=b.file_checksum OR i.source_filename=b.source_filename)
 THEN RAISE EXCEPTION '326: batch already imported'; END IF;
 IF EXISTS (SELECT FROM public.book_record b JOIN pg_temp.csv_326 c
            ON upper(regexp_replace(b.isbn,'[[:space:]-]','','g')) IN (c.isbn_13,c.isbn_10)
            WHERE c.confiance_oeuvre='Forte')
 THEN RAISE EXCEPTION '326: ISBN already present'; END IF;
 IF (SELECT count(*) FROM public.book_record) <> 2310
 OR (SELECT count(*) FROM public.authors) <> 1203
 OR (SELECT count(*) FROM public.book_author) <> 3865
 OR (SELECT count(*) FROM public.import_row) <> 3082
 OR (SELECT count(*) FROM public.book_source) <> 3211
 OR (SELECT md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C"))
     FROM public.book t) <> '0b80f5352db59d16d6ce7e1d80b76a48'
 OR (SELECT md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C"))
     FROM public.dependency t) IS DISTINCT FROM '92d447d70342d5400669474584950183'
 OR EXISTS (SELECT FROM public.authors a JOIN pg_temp.authors_326 n USING(first_name,last_name))
 OR NOT EXISTS (SELECT FROM public.book_book_id_seq WHERE last_value=3205 AND NOT is_called)
 OR NOT EXISTS (SELECT FROM public.authors_author_id_seq WHERE last_value=1232 AND is_called)
 THEN RAISE EXCEPTION '326: expected catalogue 325'; END IF;
END $$;

-- RESTART is transactional. Preview, failure and undo must preserve is_called too.
ALTER SEQUENCE public.book_book_id_seq RESTART WITH 3205;
ALTER SEQUENCE public.authors_author_id_seq RESTART WITH 1233;
INSERT INTO public.book_record (title,publisher,edition_label,publication_year,language,isbn,subject,notes)
SELECT title,publisher,edition_label,publication_year,language,isbn,subject,notes
FROM pg_temp.books_326 ORDER BY book_id;
INSERT INTO public.authors (first_name,last_name)
SELECT first_name,last_name FROM pg_temp.authors_326 ORDER BY author_id;
INSERT INTO public.book_author TABLE pg_temp.links_326;
INSERT INTO public.import_batch TABLE pg_temp.batch_326;
INSERT INTO public.import_row TABLE pg_temp.rows_326;
INSERT INTO public.book_source TABLE pg_temp.sources_326;
\ir 326_check.inc
SELECT book_id,title,authors,edition_label,publication_year,isbn
FROM public.book JOIN pg_temp.sources_326 USING(book_id) ORDER BY book_id;
