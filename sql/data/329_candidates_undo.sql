\set ON_ERROR_STOP on
BEGIN;
\ir 329_manifest.inc
\ir 329_check.inc

DELETE FROM public.book_source USING pg_temp.sources_329 s
WHERE book_source.import_row_id=s.import_row_id;
DELETE FROM public.book_author USING pg_temp.books_329 b WHERE book_author.book_id=b.book_id;
DELETE FROM public.import_row USING pg_temp.rows_329 r WHERE import_row.import_row_id=r.import_row_id;
DELETE FROM public.import_batch USING pg_temp.batch_329 b WHERE import_batch.batch_id=b.batch_id;
DELETE FROM public.book_record USING pg_temp.books_329 b WHERE book_record.book_id=b.book_id;
DELETE FROM public.authors USING pg_temp.authors_329 a WHERE authors.author_id=a.author_id;

-- Restore both called sequences only if no subsequent IDs were allocated.
DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_book_id_seq WHERE last_value=3214 AND is_called)
 THEN
   ALTER SEQUENCE public.book_book_id_seq RESTART WITH 3210;
   PERFORM nextval('public.book_book_id_seq');
 END IF;
 IF EXISTS (SELECT FROM public.authors_author_id_seq WHERE last_value=1251 AND is_called)
 THEN
   ALTER SEQUENCE public.authors_author_id_seq RESTART WITH 1243;
   PERFORM nextval('public.authors_author_id_seq');
 END IF;
END $$;
COMMIT;
