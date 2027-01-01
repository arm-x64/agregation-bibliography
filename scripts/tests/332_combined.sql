\set ON_ERROR_STOP on
DO $$
BEGIN
 IF (SELECT count(*) FROM public.book) <> 2320
 OR (SELECT count(*) FROM public.book WHERE subject IS NOT NULL) <> 1095
 OR (SELECT count(*) FROM public.book WHERE subject IS NULL) <> 1225
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR (SELECT count(*) FROM public.dependency) <> 46
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 25
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 21
 OR (SELECT count(*) FROM public.book_closure) <> 104
 OR EXISTS (SELECT 1 FROM public.book_closure WHERE book_id=prerequisite_id)
 OR (SELECT max(depth) FROM public.book_graph_stats) <> 6
 OR EXISTS (
   SELECT 1 FROM public.dependency d JOIN public.book b ON b.book_id=d.book_id
     JOIN public.book p ON p.book_id=d.prerequisite_id
   WHERE d.note LIKE '[332%' AND (b.subject IS NULL OR p.subject IS NULL)
 )
 THEN RAISE EXCEPTION '332: combined catalogue invariants violated'; END IF;
END $$;
SELECT (SELECT count(*) FROM public.book),
       (SELECT count(*) FROM public.book WHERE subject IS NOT NULL),
       (SELECT count(*) FROM public.book WHERE subject IS NULL),
       (SELECT count(*) FROM public.book_source),
       (SELECT count(*) FROM public.dependency),
       (SELECT count(*) FROM public.book_closure),
       (SELECT max(depth) FROM public.book_graph_stats);
