\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/330_prior.inc
\ir ../../sql/data/330_dependencies.inc
\ir ../../sql/data/332_dependencies.inc
\ir ../../sql/data/333_dependencies.inc
\ir ../../sql/data/334_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 66
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 32
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 34
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 THEN RAISE EXCEPTION 'Incorrect 334 edges, notes or kinds'; END IF;
 IF (SELECT count(*) FROM public.book_closure) <> 153
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 OR EXISTS (
   VALUES (1012,2412),(1067,1064),(3157,1012),(3157,2412),(3157,734),(938,734),(938,2412),(1535,2412)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) OR (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6
 OR (SELECT count(*) FROM (SELECT book_id FROM public.dependency UNION SELECT prerequisite_id FROM public.dependency) b) <> 54
 OR EXISTS (
   VALUES (1012,2,1,2),(1067,3,1,3),(3157,5,2,9),(1106,4,2,5),
          (486,1,1,1),(1535,2,1,2),(938,5,2,7)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Unexpected closure, depth or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (2412,3157,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through prior algebra branch accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 BEGIN
   INSERT INTO public.dependency VALUES (2412,1535,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through optional reading accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET prerequisite_id=3157
   WHERE book_id=1106 AND prerequisite_id=1550;
   RAISE EXCEPTION 'Cyclic update through Cohen accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs,max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
