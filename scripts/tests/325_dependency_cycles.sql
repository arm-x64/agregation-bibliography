-- Clean 324 + 325 only. No test fixture survives this transaction.
\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/325_prior.inc
\ir ../../sql/data/325_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 24
 OR (SELECT count(*) FROM public.dependency WHERE kind='ESSENTIAL') <> 8
 OR (SELECT count(*) FROM public.dependency WHERE kind='RECOMMENDED') <> 16
 OR EXISTS (
   TABLE pg_temp.prior_325
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_325
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) OR EXISTS (
   VALUES (1105,756,'RECOMMENDED'), (2993,1105,'RECOMMENDED')
   EXCEPT SELECT book_id, prerequisite_id, kind FROM public.dependency
 ) THEN RAISE EXCEPTION 'Incorrect 321-325 dependencies'; END IF;

 -- 3 new ancestors for Demailly and 4 each for Allaire and its two successors.
 IF (SELECT count(*) FROM public.book_closure) <> 68 OR EXISTS (
   SELECT FROM public.book_closure WHERE book_id=prerequisite_id
   OR (book_id,prerequisite_id) IN ((2220,2231),(2231,2220),(756,2993))
 ) OR EXISTS (
   SELECT b, p FROM unnest(ARRAY[1105,2993,2037,526]) b
   CROSS JOIN unnest(ARRAY[2412,1064,756,1105]) p WHERE b<>p
   EXCEPT SELECT book_id, prerequisite_id FROM public.book_closure
 ) THEN RAISE EXCEPTION 'Wrong closure, cycle or spurious X102 path'; END IF;

 IF (SELECT max(depth) FROM public.book_graph_stats) IS DISTINCT FROM 6 OR EXISTS (
   VALUES (1105,3,2,4), (2993,4,3,9), (2037,5,1,10), (526,6,1,11)
   EXCEPT SELECT book_id, depth, direct_prerequisites, total_prerequisites
   FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id,study_position FROM public.book_study_order)
   SELECT FROM public.dependency d LEFT JOIN positions b ON b.book_id=d.book_id
   LEFT JOIN positions p ON p.book_id=d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Incorrect depth, distinct prerequisites or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (1105,1105,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Self-edge accepted';
 EXCEPTION WHEN check_violation THEN NULL;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (756,2993,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Cycle through both 325 links accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;

 -- Test-only bridges join 321 -> 322 -> 325 -> 324 -> 323 in reading order.
 -- Remove shorter routes so the rejected update must cross every batch.
 DELETE FROM public.dependency WHERE (book_id,prerequisite_id) IN ((1105,1693),(2993,3007));
 INSERT INTO public.dependency VALUES (2412,3007,'RECOMMENDED',NULL), (529,526,'ESSENTIAL',NULL);
 BEGIN
   UPDATE public.dependency SET book_id=1693, prerequisite_id=2231
   WHERE book_id=1629 AND prerequisite_id=3007;
   RAISE EXCEPTION 'Cyclic update through five batches accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs, max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
