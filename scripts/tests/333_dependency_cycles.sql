\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/330_prior.inc
\ir ../../sql/data/330_dependencies.inc
\ir ../../sql/data/332_dependencies.inc
\ir ../../sql/data/333_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 57
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 29
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 28
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 THEN RAISE EXCEPTION 'Incorrect 333 edges, notes or kinds'; END IF;
 IF (SELECT count(*) FROM public.book_closure) <> 128
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (582,734),(1074,734),(1030,734),(1852,734),(1848,1851),(898,1851),(1550,529),
          (1106,734),(1106,529),(1106,582)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR EXISTS (
   VALUES (529,1,1,1),(582,2,1,2),(1074,2,1,2),(1852,2,1,2),
          (1848,2,2,2),(898,3,1,3),(1550,3,2,3),(1106,4,1,4),(526,6,1,11)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Unexpected closure, depth or study order'; END IF;

 -- Old probability branch participates in the new paths.
 BEGIN
   INSERT INTO public.dependency VALUES (734,1030,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through prior probability branch accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 -- Even optional reading links participate in cycle detection.
 BEGIN
   INSERT INTO public.dependency VALUES (734,898,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through optional reading accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET prerequisite_id=1106
   WHERE book_id=1550 AND prerequisite_id=734;
   RAISE EXCEPTION 'Cyclic update through Shoup accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
