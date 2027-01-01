\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/330_prior.inc
\ir ../../sql/data/330_dependencies.inc
\ir ../../sql/data/332_dependencies.inc
\ir ../../sql/data/333_dependencies.inc
\ir ../../sql/data/334_dependencies.inc
\ir ../../sql/data/335_dependencies.inc
\ir ../../sql/data/336_dependencies.inc
\ir ../../sql/data/337_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 99
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 46
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 53
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_335 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_336 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_337 EXCEPT TABLE public.dependency)
 THEN RAISE EXCEPTION 'Incorrect 337 edges, notes or kinds'; END IF;
 IF (SELECT count(*) FROM public.book_closure) <> 244
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (1075,1487),(1075,1349),(570,1693),(570,1487),(761,1498),(761,3211),
          (942,3003),(961,1693),(3003,1693),(2995,1693)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR EXISTS (
   SELECT FROM public.book_closure
   WHERE (book_id,prerequisite_id) IN ((1075,1455),(1455,1075),(3007,1455),(1455,3007))
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR (SELECT count(*) FROM (SELECT book_id FROM public.dependency UNION SELECT prerequisite_id FROM public.dependency) b) <> 76
 OR EXISTS (
   VALUES (1487,1,1,1),(1078,2,2,3),(1075,3,1,4),(1455,2,2,3),(570,3,1,4),
          (761,3,3,5),(959,4,1,4),(942,5,1,5),(961,5,1,5),(3003,3,1,3),
          (3007,2,2,3),(2995,2,1,2),(526,6,1,11)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Unexpected closure, depth or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (1498,761,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through prior complex-analysis branch accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 BEGIN
   INSERT INTO public.dependency VALUES (3003,961,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through optional reading accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET prerequisite_id=1075
   WHERE book_id=1078 AND prerequisite_id=1487;
   RAISE EXCEPTION 'Cyclic update through Functional Analysis accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
