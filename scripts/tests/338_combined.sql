\set ON_ERROR_STOP on
DO $$
BEGIN
 IF (SELECT count(*) FROM public.book) <> 2320
 OR (SELECT count(*) FROM public.book WHERE isbn IS NULL) <> 1740
 OR (SELECT count(*) FROM public.book WHERE publication_year IS NULL) <> 1331
 OR (SELECT count(*) FROM public.book WHERE subject IS NOT NULL) <> 2256
 OR (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 64
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR (SELECT count(*) FROM public.dependency) <> 107
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 50
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 57
 OR (SELECT count(*) FROM public.book_closure) <> 267
 OR EXISTS (SELECT 1 FROM public.book_closure WHERE book_id=prerequisite_id)
 OR (SELECT max(depth) FROM public.book_graph_stats) <> 6
 OR EXISTS (
   SELECT 1 FROM public.dependency d JOIN public.book b ON b.book_id=d.book_id
     JOIN public.book p ON p.book_id=d.prerequisite_id
   WHERE d.note LIKE '[338%' AND (b.subject IS NULL OR p.subject IS NULL)
 )
 THEN RAISE EXCEPTION '338: combined catalogue invariants violated'; END IF;
END $$;
SELECT (SELECT count(*) FROM public.book),
       (SELECT count(*) FROM public.book WHERE isbn IS NOT NULL),
       (SELECT count(*) FROM public.book WHERE isbn IS NULL),
       (SELECT count(*) FROM public.book WHERE subject IS NOT NULL),
       (SELECT count(*) FROM public.book WHERE subject IS NULL),
       (SELECT count(*) FROM public.book_source),
       (SELECT count(*) FROM public.dependency),
       (SELECT count(*) FROM public.book_closure),
       (SELECT max(depth) FROM public.book_graph_stats);
