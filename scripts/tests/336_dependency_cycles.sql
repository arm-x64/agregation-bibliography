\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/330_prior.inc
\ir ../../sql/data/330_dependencies.inc
\ir ../../sql/data/332_dependencies.inc
\ir ../../sql/data/333_dependencies.inc
\ir ../../sql/data/334_dependencies.inc
\ir ../../sql/data/335_dependencies.inc
\ir ../../sql/data/336_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 87
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 40
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 47
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_335 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_336 EXCEPT TABLE public.dependency)
 THEN RAISE EXCEPTION 'Incorrect 336 edges, notes or kinds'; END IF;
 IF (SELECT count(*) FROM public.book_closure) <> 209
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (676,734),(2221,1695),(780,734),(780,2220),(780,1693),(2219,529),
          (585,734),(585,3211),(2226,734),(564,734),(1459,734)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR EXISTS (
   SELECT FROM public.book_closure
   WHERE (book_id,prerequisite_id) IN ((2220,2231),(2231,2220),(585,2226),(2226,585))
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR (SELECT count(*) FROM (SELECT book_id FROM public.dependency UNION SELECT prerequisite_id FROM public.dependency) b) <> 69
 OR EXISTS (
   VALUES (676,3,1,3),(2221,4,1,4),(780,5,2,8),(2219,4,1,5),(585,3,3,5),
          (2226,3,1,3),(564,4,1,4),(1459,4,1,4)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Unexpected closure, depth or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (734,780,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through prior discrete probability branch accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 BEGIN
   INSERT INTO public.dependency VALUES (2231,1459,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through optional reading accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET prerequisite_id=780
   WHERE book_id=2219 AND prerequisite_id=2220;
   RAISE EXCEPTION 'Cyclic update through stochastic calculus accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
