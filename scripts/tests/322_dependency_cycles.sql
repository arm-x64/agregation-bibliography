-- Check an exact 321 + 322 restore. Try invalid edits in subtransactions.
\set ON_ERROR_STOP on
BEGIN;
\ir ../../sql/data/321_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 11 OR EXISTS (
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) OR EXISTS (
   VALUES (1064,2412,'RECOMMENDED'), (756,1064,'RECOMMENDED'),
          (3089,756,'RECOMMENDED'), (3097,3089,'ESSENTIAL'), (3097,453,'ESSENTIAL')
   EXCEPT SELECT book_id, prerequisite_id, kind FROM public.dependency
 ) THEN RAISE EXCEPTION 'Unexpected combined dependencies'; END IF;

 IF EXISTS (SELECT FROM public.book_closure WHERE book_id = prerequisite_id)
 OR (SELECT count(*) FROM public.book_closure) <> 23 OR EXISTS (
   VALUES (3097,2412), (3097,1693), (1629,1693)
   EXCEPT SELECT book_id, prerequisite_id FROM public.book_closure
 ) THEN RAISE EXCEPTION 'Cycle or missing prerequisite path'; END IF;

 IF NOT EXISTS (
   SELECT FROM public.book_graph_stats WHERE book_id = 3097 AND depth = 4
    AND direct_prerequisites = 2 AND total_prerequisites = 6
 ) OR EXISTS (
   WITH positions AS MATERIALIZED (SELECT book_id, study_position FROM public.book_study_order)
   SELECT FROM public.dependency d
   LEFT JOIN positions b ON b.book_id = d.book_id
   LEFT JOIN positions p ON p.book_id = d.prerequisite_id
   WHERE (p.study_position < b.study_position) IS NOT TRUE
 ) THEN RAISE EXCEPTION 'Incorrect depth, closure count or study order'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (756,756,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Self-edge accepted';
 EXCEPTION WHEN check_violation THEN NULL;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (756,3089,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Reverse edge accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (2412,3097,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Mixed five-book cycle accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET book_id = 1693, prerequisite_id = 3097
   WHERE book_id = 1078 AND prerequisite_id = 1349;
   RAISE EXCEPTION 'Cyclic update across steps accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 UPDATE public.dependency SET book_id = 2412, prerequisite_id = 1064
 WHERE book_id = 1064 AND prerequisite_id = 2412;
 IF NOT FOUND THEN RAISE EXCEPTION 'Valid reversal skipped'; END IF;
END $$;
ROLLBACK;
