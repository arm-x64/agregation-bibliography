-- Compare every column before any deletion. Also inspect both ends of cascading links.
DO $$
BEGIN
 IF EXISTS (TABLE pg_temp.books_329 EXCEPT TABLE public.book_record)
 OR EXISTS (TABLE pg_temp.authors_329 EXCEPT TABLE public.authors)
 OR EXISTS (TABLE pg_temp.batch_329 EXCEPT TABLE public.import_batch)
 OR EXISTS (TABLE pg_temp.rows_329 EXCEPT TABLE public.import_row)
 OR EXISTS (TABLE pg_temp.sources_329 EXCEPT TABLE public.book_source)
 OR EXISTS (TABLE pg_temp.links_329 EXCEPT TABLE public.book_author)
 THEN RAISE EXCEPTION '329: missing or edited batch data'; END IF;
 IF EXISTS (SELECT FROM public.import_row WHERE batch_id IN (SELECT batch_id FROM pg_temp.batch_329)
            AND import_row_id NOT IN (SELECT import_row_id FROM pg_temp.rows_329))
 OR EXISTS (SELECT * FROM public.book_source
            WHERE book_id BETWEEN 3211 AND 3214 OR import_row_id IN (SELECT import_row_id FROM pg_temp.rows_329)
            EXCEPT TABLE pg_temp.sources_329)
 OR EXISTS (SELECT * FROM public.book_author
            WHERE book_id BETWEEN 3211 AND 3214 OR author_id BETWEEN 1244 AND 1251
            EXCEPT TABLE pg_temp.links_329)
 OR EXISTS (SELECT FROM public.book_availability WHERE book_id BETWEEN 3211 AND 3214)
 OR EXISTS (SELECT FROM public.dependency WHERE book_id BETWEEN 3211 AND 3214
            OR prerequisite_id BETWEEN 3211 AND 3214)
 THEN RAISE EXCEPTION '329: additional references to batch'; END IF;
END $$;
