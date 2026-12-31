-- Compare the complete 321–327 manifests, including notes, before and after 330.
\ir 325_prior.inc
\ir 325_dependencies.inc
\ir 327_dependencies.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM pg_temp.prior_325) <> 22
 OR (SELECT count(*) FROM pg_temp.edges_325) <> 2
 OR (SELECT count(*) FROM pg_temp.edges_327) <> 8
 OR EXISTS (
   TABLE pg_temp.prior_325
   UNION ALL SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_325
   UNION ALL SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_327
   EXCEPT SELECT book_id,prerequisite_id,kind,note FROM public.dependency
 ) THEN RAISE EXCEPTION '330: missing or edited prior dependency'; END IF;
END $$;
