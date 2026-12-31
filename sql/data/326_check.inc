-- Compare every column before any deletion. Also inspect both ends of cascading links.
DO $$
BEGIN
 IF EXISTS (TABLE pg_temp.books_326 EXCEPT TABLE public.book_record)
 OR EXISTS (TABLE pg_temp.authors_326 EXCEPT TABLE public.authors)
 OR EXISTS (TABLE pg_temp.batch_326 EXCEPT TABLE public.import_batch)
 OR EXISTS (TABLE pg_temp.rows_326 EXCEPT TABLE public.import_row)
 OR EXISTS (TABLE pg_temp.sources_326 EXCEPT TABLE public.book_source)
 OR EXISTS (TABLE pg_temp.links_326 EXCEPT TABLE public.book_author)
 THEN RAISE EXCEPTION '326: missing or edited batch data'; END IF;
 IF EXISTS (SELECT FROM public.import_row WHERE batch_id IN (SELECT batch_id FROM pg_temp.batch_326)
            AND import_row_id NOT IN (SELECT import_row_id FROM pg_temp.rows_326))
 OR EXISTS (SELECT * FROM public.book_source
            WHERE book_id BETWEEN 3205 AND 3210 OR import_row_id IN (SELECT import_row_id FROM pg_temp.rows_326)
            EXCEPT TABLE pg_temp.sources_326)
 OR EXISTS (SELECT * FROM public.book_author
            WHERE book_id BETWEEN 3205 AND 3210 OR author_id BETWEEN 1233 AND 1243
            EXCEPT TABLE pg_temp.links_326)
 OR EXISTS (SELECT FROM public.book_availability WHERE book_id BETWEEN 3205 AND 3210)
 OR EXISTS (SELECT FROM public.dependency WHERE book_id BETWEEN 3205 AND 3210
            OR prerequisite_id BETWEEN 3205 AND 3210)
 THEN RAISE EXCEPTION '326: additional references to batch'; END IF;
END $$;
