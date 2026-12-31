-- Clean 321 + 322 + 323 + 324 only. Both dependency kinds count.
\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/324_dependencies.inc
\ir ../../sql/data/321_dependencies.inc
\ir ../../sql/data/322_dependencies.inc
\ir ../../sql/data/323_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 22
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 8
 OR EXISTS (
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_322
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_323
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_324
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) THEN RAISE EXCEPTION 'Incorrect exact combined rows'; END IF;

 IF (SELECT count(*) FROM public.book_closure) <> 53 OR EXISTS (
   SELECT FROM public.book_closure WHERE book_id=prerequisite_id
   OR (book_id,prerequisite_id) IN ((2220,2231),(2231,2220))
 ) OR EXISTS (
   VALUES (1105,1693), (2993,1096), (2993,3007), (2993,1349), (2993,1487), (2993,1693),
          (2037,2993), (2037,1096), (2037,3007), (2037,1349), (2037,1487), (2037,1693),
          (526,2037), (526,2993), (526,1096), (526,3007), (526,1349), (526,1487), (526,1693)
   EXCEPT SELECT book_id,prerequisite_id FROM public.book_closure
 ) THEN RAISE EXCEPTION 'Incorrect combined reachability, cycle or omitted X102 path'; END IF;

 IF EXISTS (
   VALUES (1105,1,1,1), (2993,3,2,5), (2037,4,1,6), (526,5,1,7)
   EXCEPT SELECT book_id,depth,direct_prerequisites,total_prerequisites FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Incorrect graph statistics or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (526,526,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Self-edge accepted';
 EXCEPTION WHEN check_violation THEN NULL;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (1693,526,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through 321 and 324 accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 -- Test-only reading-order bridge spans all four batches.
 INSERT INTO public.dependency VALUES (529,3097,'RECOMMENDED',NULL), (526,1030,'ESSENTIAL',NULL);
 BEGIN
   UPDATE public.dependency SET book_id=1693, prerequisite_id=526
   WHERE book_id=2037 AND prerequisite_id=2993;
   RAISE EXCEPTION 'Cyclic update through all batches accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 UPDATE public.dependency SET book_id=1693, prerequisite_id=1105
 WHERE book_id=1105 AND prerequisite_id=1693;
 IF NOT FOUND THEN RAISE EXCEPTION 'Valid reversal skipped'; END IF;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs, max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
