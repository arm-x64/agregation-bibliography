-- Clean 321 + 322 + 323 only. Exercise both kinds and both trigger operations.
\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/321_dependencies.inc
\ir ../../sql/data/322_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 17 OR EXISTS (
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_322
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) OR EXISTS (
   VALUES (1695,529,'RECOMMENDED'), (2231,1695,'ESSENTIAL'),
          (2220,1695,'ESSENTIAL'), (2220,1693,'ESSENTIAL'),
          (1030,2220,'RECOMMENDED'), (1030,2231,'RECOMMENDED')
   EXCEPT SELECT book_id, prerequisite_id, kind FROM public.dependency
 ) THEN RAISE EXCEPTION 'Unexpected combined dependencies'; END IF;

 IF (SELECT count(*) FROM public.book_closure) <> 34 OR EXISTS (
   SELECT FROM public.book_closure WHERE book_id = prerequisite_id
   OR (book_id, prerequisite_id) IN ((2220,2231), (2231,2220))
 ) OR EXISTS (
   VALUES (1695,529), (2231,1695), (2231,529), (2220,529), (2220,1693),
          (2220,1695), (1030,529), (1030,1695), (1030,1693), (1030,2220),
          (1030,2231), (3097,1693), (3097,2412), (1629,1693)
   EXCEPT SELECT book_id, prerequisite_id FROM public.book_closure
 ) THEN RAISE EXCEPTION 'Cycle, spurious X102 path or wrong closure'; END IF;

 IF EXISTS (
   VALUES (1030,3,2,5), (2220,2,2,3), (2231,2,1,2), (3097,4,2,6)
   EXCEPT SELECT book_id, depth, direct_prerequisites, total_prerequisites
   FROM public.book_graph_stats
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id, study_position FROM public.book_study_order)
   SELECT FROM public.dependency d
   LEFT JOIN positions b ON b.book_id = d.book_id
   LEFT JOIN positions p ON p.book_id = d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Incorrect depth, distinct prerequisites or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (529,529,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Self-edge accepted';
 EXCEPTION WHEN check_violation THEN NULL;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (1695,2220,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Reverse edge accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (529,1030,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Cycle through both branches accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 -- Test-only bridge in reading order: 1693 → 453 → 3097 → 529 → 1695 → 2231.
 INSERT INTO public.dependency VALUES (529,3097,'RECOMMENDED',NULL);
 BEGIN
   UPDATE public.dependency SET book_id = 1693, prerequisite_id = 2231
   WHERE book_id = 1030 AND prerequisite_id = 2231;
   RAISE EXCEPTION 'Cyclic update through all three batches accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 UPDATE public.dependency SET book_id = 2231, prerequisite_id = 1030
 WHERE book_id = 1030 AND prerequisite_id = 2231;
 IF NOT FOUND THEN RAISE EXCEPTION 'Valid reversal skipped'; END IF;
END $$;
ROLLBACK;

SELECT count(*) AS reachable_pairs, max(depth) AS longest_path
FROM public.book_closure JOIN public.book_graph_stats USING (book_id);
