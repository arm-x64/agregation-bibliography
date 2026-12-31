\set ON_ERROR_STOP on
BEGIN;
\ir 327_dependencies.inc
DO $$
DECLARE removed integer;
BEGIN
 DELETE FROM public.dependency d USING pg_temp.edges_327 e
 WHERE (d.book_id,d.prerequisite_id,d.kind,d.note) =
       (e.book_id,e.prerequisite_id,e.kind,e.note);
 GET DIAGNOSTICS removed = ROW_COUNT;
 IF removed <> 8 THEN
   RAISE EXCEPTION '327: missing or edited dependency, undo cancelled';
 END IF;
END $$;
COMMIT;
