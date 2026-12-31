\ir 329_manifest.inc

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.import_batch i, pg_temp.batch_329 b
            WHERE i.file_checksum=b.file_checksum OR i.source_filename=b.source_filename)
 THEN RAISE EXCEPTION '329: batch already imported'; END IF;
 IF EXISTS (SELECT FROM public.book_record b JOIN pg_temp.csv_326 c
            ON upper(regexp_replace(b.isbn,'[[:space:]-]','','g')) IN (c.isbn_13,c.isbn_10)
            JOIN pg_temp.review_329 r USING (repere))
 THEN RAISE EXCEPTION '329: ISBN already present'; END IF;
 IF (SELECT count(*) FROM public.book_record) <> 2316
 OR (SELECT count(*) FROM public.authors) <> 1214
 OR (SELECT count(*) FROM public.book_author) <> 3876
 OR (SELECT count(*) FROM public.import_batch) <> 44
 OR (SELECT count(*) FROM public.import_row) <> 3088
 OR (SELECT count(*) FROM public.book_source) <> 3217
 OR (SELECT md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C"))
     FROM public.book t) IS DISTINCT FROM '6087c8f152a26fdc800af7073c390e06'
 OR (SELECT md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C"))
     FROM public.dependency t) IS DISTINCT FROM '10ce3d2171857c37d9af3f6af188c7e8'
 OR EXISTS (SELECT FROM public.authors a JOIN pg_temp.authors_329 n USING(first_name,last_name))
 OR NOT EXISTS (SELECT FROM public.book_book_id_seq WHERE last_value=3210 AND is_called)
 OR NOT EXISTS (SELECT FROM public.authors_author_id_seq WHERE last_value=1243 AND is_called)
 THEN RAISE EXCEPTION '329: expected catalogue 328'; END IF;
END $$;

-- RESTART is transactional. Preview, failure and undo must preserve is_called too.
ALTER SEQUENCE public.book_book_id_seq RESTART WITH 3211;
ALTER SEQUENCE public.authors_author_id_seq RESTART WITH 1244;
INSERT INTO public.book_record (title,publisher,edition_label,publication_year,language,isbn,subject,notes)
SELECT title,publisher,edition_label,publication_year,language,isbn,subject,notes
FROM pg_temp.books_329 ORDER BY book_id;
INSERT INTO public.authors (first_name,last_name)
SELECT first_name,last_name FROM pg_temp.authors_329 ORDER BY author_id;
INSERT INTO public.book_author TABLE pg_temp.links_329;
INSERT INTO public.import_batch TABLE pg_temp.batch_329;
INSERT INTO public.import_row TABLE pg_temp.rows_329;
INSERT INTO public.book_source TABLE pg_temp.sources_329;
\ir 329_check.inc
SELECT book_id,title,authors,edition_label,publication_year,isbn
FROM public.book JOIN pg_temp.sources_329 USING(book_id) ORDER BY book_id;
