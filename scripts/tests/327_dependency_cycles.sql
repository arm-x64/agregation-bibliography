-- Clean 326 plus 327. Compare the entire old graph and the new edges independently.
\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/325_prior.inc
\ir ../../sql/data/325_dependencies.inc
\ir ../../sql/data/327_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 32
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 14
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 18
 OR EXISTS (
   TABLE pg_temp.prior_325
   UNION ALL SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_325
   UNION ALL SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_327
   EXCEPT SELECT book_id,prerequisite_id,kind,note FROM public.dependency
 ) OR EXISTS (
   VALUES (3207,1693,'ESSENTIAL'),(3207,3205,'RECOMMENDED'),
          (3208,1693,'ESSENTIAL'),(3208,3206,'RECOMMENDED'),
          (3209,3207,'ESSENTIAL'),(3210,3208,'ESSENTIAL'),
          (3210,3205,'ESSENTIAL'),(3210,1096,'ESSENTIAL')
   EXCEPT SELECT book_id,prerequisite_id,kind FROM public.dependency
 ) THEN RAISE EXCEPTION 'Incorrect dependencies or kinds'; END IF;

 IF (SELECT count(*) FROM public.book_closure) <> 80
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (3209,1693),(3209,3205),(3210,1693),(3210,3206)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR EXISTS (
   VALUES (3205,0,0,0),(3206,0,0,0),(3207,1,2,2),(3208,1,2,2),
          (3209,2,1,3),(3210,2,3,5),(526,6,1,11)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites
   FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Incorrect closure, depth or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (3206,3210,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through Nagle and Strauss accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 -- Test-only bridge from Bonnans to Strang. Close the path from Lang to Farlow.
 INSERT INTO public.dependency VALUES (3205,526,'RECOMMENDED',NULL);
 BEGIN
   UPDATE public.dependency SET book_id=756,prerequisite_id=3209
   WHERE book_id=1629 AND prerequisite_id=3007;
   RAISE EXCEPTION 'Cyclic update through 325, 324 and 327 accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
