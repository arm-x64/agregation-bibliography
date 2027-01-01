\ir 337_dependencies.inc
DO $$
DECLARE removed integer;
BEGIN
 DELETE FROM public.dependency d USING pg_temp.edges_337 e
 WHERE (d.book_id,d.prerequisite_id,d.kind,d.note) =
       (e.book_id,e.prerequisite_id,e.kind,e.note);
 GET DIAGNOSTICS removed = ROW_COUNT;
 IF removed <> 12 THEN
   RAISE EXCEPTION '337 graph: missing or edited dependency, undo cancelled';
 END IF;
END $$;
