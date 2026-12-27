-- Run after 321 on a clean restore. No test edge may survive.
\set ON_ERROR_STOP on
BEGIN;
DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 6 OR EXISTS (
   VALUES (1349,1693,'RECOMMENDED'), (453,1693,'RECOMMENDED'),
          (3007,1349,'ESSENTIAL'), (3007,1487,'ESSENTIAL'),
          (1629,3007,'RECOMMENDED'), (1078,1349,'RECOMMENDED')
   EXCEPT SELECT book_id, prerequisite_id, kind FROM public.dependency
 ) THEN RAISE EXCEPTION 'Wrong dependencies or kinds'; END IF;

 IF EXISTS (
   WITH RECURSIVE paths(a,b) AS (
     SELECT book_id, prerequisite_id FROM public.dependency
     UNION
     SELECT p.a, d.prerequisite_id FROM paths p JOIN public.dependency d ON p.b = d.book_id
   )
   SELECT FROM paths WHERE a = b
 ) OR NOT EXISTS (SELECT FROM public.book_closure WHERE book_id = 1629 AND prerequisite_id = 1693)
 THEN RAISE EXCEPTION 'Cycle or missing mixed path'; END IF;

 BEGIN
   INSERT INTO public.dependency VALUES (1349,1349,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Self-edge accepted';
 EXCEPTION WHEN check_violation THEN NULL;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (1349,3007,'RECOMMENDED',NULL);
   RAISE EXCEPTION 'Reverse edge accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   INSERT INTO public.dependency VALUES (1693,1629,'ESSENTIAL',NULL);
   RAISE EXCEPTION 'Mixed four-book cycle accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 BEGIN
   UPDATE public.dependency SET book_id = 1693, prerequisite_id = 3007
   WHERE book_id = 453 AND prerequisite_id = 1693;
   RAISE EXCEPTION 'Cyclic update accepted';
 EXCEPTION WHEN check_violation THEN
   IF SQLERRM NOT LIKE 'Dependency would create a cycle:%' THEN RAISE; END IF;
 END;
 -- A valid change is accepted when the old edge is excluded from traversal.
 UPDATE public.dependency SET book_id = 1693, prerequisite_id = 453
 WHERE book_id = 453 AND prerequisite_id = 1693;
 IF NOT FOUND THEN RAISE EXCEPTION 'Valid reversal skipped'; END IF;
END $$;
ROLLBACK;
