\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/330_prior.inc
\ir ../../sql/data/330_dependencies.inc
\ir ../../sql/data/332_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 46
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 25
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 21
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 THEN RAISE EXCEPTION 'Incorrect 332 edges, notes or kinds'; END IF;
 IF (SELECT count(*) FROM public.book_closure) <> 104
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (738,671),(833,1096),(2350,1096),
          (3115,2350),(3115,1104),(3115,1096),(3115,1349),(3115,1693)
   EXCEPT SELECT book_id, prerequisite_id FROM public.book_closure
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR EXISTS (
   VALUES (738,2,1,2),(833,2,2,3),(2350,2,1,2),(3115,3,2,5),(526,6,1,11)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Unexpected closure, depth or study order'; END IF;

 -- Multistep cycle in affine/projective branch.
 BEGIN
   INSERT INTO public.dependency VALUES (671,738,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through Audin and Kloeckner accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 -- Even optional reading links participate in cycle detection.
 BEGIN
   INSERT INTO public.dependency VALUES (1096,3115,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through optional reading accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET prerequisite_id=3115
   WHERE book_id=1104 AND prerequisite_id=1096;
   RAISE EXCEPTION 'Cyclic update through Lafontaine and Milnor accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
