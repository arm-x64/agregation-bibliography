SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.book_record, public.authors, public.book_author, public.book_source IN SHARE MODE;
\ir 330_prior.inc
\ir 330_dependencies.inc
\ir 332_dependencies.inc
\ir 333_dependencies.inc
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 46
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '333 graph: expected 46 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (529,'Graphes et combinatoire','Francette BORIES-LONGUET; Jorge Luis RAMÍREZ ALFONSÍN','Ellipses',2015,NULL,NULL,'9782340005402'),
    (582,'Au-delà des ponts de Königsberg. Théorie des graphes. Problèmes, théorie, algorithmes','Olivier COGIS; Claudine ROBERT','Vuibert',2003,NULL,NULL,'9782711753215'),
    (734,'Éléments de mathématiques discrètes','Mathieu JAUME','Ellipses',2016,NULL,NULL,'9782340014800'),
    (898,'Éléments de théorie des automates','Jacques SAKAROVITCH','Vuibert',2003,NULL,NULL,'9782711748075'),
    (1074,'Enumerative combinatorics','Richard P. STANLEY','Wadsworth & Brooks',1986,NULL,'Volume I','9780534065461'),
    (1106,'A Computational Introduction to Number Theory and Algebra','Victor SHOUP','Cambridge University Press',2008,'2nd edition',NULL,'9780521516440'),
    (1550,'Algorithmique. 3ème','Thomas H. CORMEN; Charles E. LEISERSON; Ronald L. RIVEST; Clifford STEIN','Dunod',2010,'3e édition',NULL,'9782100545261'),
    (1848,'Introduction to the theory of computation','Michael SIPSER','Cengage Learning',2013,'3rd edition',NULL,NULL),
    (1851,'Logique mathématique : cours et exercices corrigés','René CORI; Daniel LASCAR','Dunod',2003,'Tome 1',NULL,'9782100054527'),
    (1852,'Logique mathématique : cours et exercices corrigés','René CORI; Daniel LASCAR','Dunod',2020,'Tome 2',NULL,'9782100807703')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book WHERE subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_333 UNION SELECT prerequisite_id FROM pg_temp.edges_333
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '333 graph: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_333 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 57
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '333 graph: incomplete or cyclic graph'; END IF;
END $$;
