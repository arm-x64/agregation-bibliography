\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/330_prior.inc
\ir ../../sql/data/330_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 38
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 19
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 19
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (
   VALUES (3212,1693,'ESSENTIAL'),(3212,3211,'RECOMMENDED'),
          (3213,1096,'ESSENTIAL'),(3213,3212,'ESSENTIAL'),
          (3214,1096,'ESSENTIAL'),(3214,3212,'ESSENTIAL')
   EXCEPT SELECT book_id,prerequisite_id,kind FROM public.dependency
 ) THEN RAISE EXCEPTION 'Incorrect edges, notes or kinds'; END IF;

 IF (SELECT count(*) FROM public.book_closure) <> 90
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (3212,1693),(3212,3211),
          (3213,1096),(3213,3212),(3213,1693),(3213,3211),
          (3214,1096),(3214,3212),(3214,1693),(3214,3211)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR EXISTS (
   VALUES (3211,0,0,0),(3212,1,2,2),(3213,2,2,4),(3214,2,2,4),
          (3209,2,1,3),(3210,2,3,5),(526,6,1,11)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites
   FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Incorrect closure, depth or study order'; END IF;

 -- Even the optional Anton branch must participate in cycle detection.
 BEGIN
   INSERT INTO public.dependency VALUES (3211,3214,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through Zill and Pinsky accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 -- Test-only bridge Myint-U → Boyce → Farlow. Close it via Zill.
 INSERT INTO public.dependency VALUES (3207,3213,'RECOMMENDED',NULL);
 BEGIN
   UPDATE public.dependency SET prerequisite_id=3209
   WHERE book_id=3212 AND prerequisite_id=1693;
   RAISE EXCEPTION 'Cyclic update through 327 and 330 accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
