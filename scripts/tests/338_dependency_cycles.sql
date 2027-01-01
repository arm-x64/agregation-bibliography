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
\ir ../../sql/data/338_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 107
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 50
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 57
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_335 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_336 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_337 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_338 EXCEPT TABLE public.dependency)
 THEN RAISE EXCEPTION 'Incorrect 338 edges, notes or kinds'; END IF;
 IF (SELECT count(*) FROM public.book_closure) <> 267
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (557,1096),(2350,557),(3115,557),(670,2412),(670,1096),(670,1693),
          (895,671),(895,1498),(895,1064),(895,557),(895,1349),(895,1096)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR EXISTS (
   SELECT FROM public.book_closure
   WHERE (book_id,prerequisite_id) IN ((670,2350),(2350,670),(895,3115),(3115,895))
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR (SELECT count(*) FROM (SELECT book_id FROM public.dependency UNION SELECT prerequisite_id FROM public.dependency) b) <> 79
 OR EXISTS (
   VALUES (557,2,1,2),(2350,3,2,3),(670,3,3,7),(895,4,3,12),(3115,4,2,6)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Unexpected closure, depth or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (2412,895,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through prior algebra branch accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 BEGIN
   INSERT INTO public.dependency VALUES (557,3115,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through optional reading accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET prerequisite_id=895
   WHERE book_id=670 AND prerequisite_id=1349;
   RAISE EXCEPTION 'Cyclic update through Riemann surfaces accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
