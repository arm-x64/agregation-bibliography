SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.book_record, public.authors, public.book_author, public.book_source IN SHARE MODE;
\ir 330_prior.inc
\ir 330_dependencies.inc
\ir 332_dependencies.inc
\ir 333_dependencies.inc
\ir 334_dependencies.inc
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 57
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '334 graph: expected 57 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (486,'Arithmétique et cryptologie','Gilles BAILLY-MAÎTRE','Ellipses',2012,NULL,NULL,'9782729874889'),
    (938,'Exercices et problèmes de cryptographie','Damien VERGNAUD','Dunod',2018,'3e édition',NULL,'9782100784615'),
    (1012,'Théorie de galois Niveau L3-M1','Ivan GOZARD','Éditions Ellipses',2009,'2e édition',NULL,'2729842772'),
    (1064,'Algèbre pour la licence 3','Jean-Jacques RISLER; Pascal BOYER','Dunod',2006,NULL,NULL,'9782100494989'),
    (1067,'Théorie algébrique des nombres','Pierre SAMUEL','Hermann',1971,'2e édition',NULL,'9782705655891'),
    (1106,'A Computational Introduction to Number Theory and Algebra','Victor SHOUP','Cambridge University Press',2008,'2nd edition',NULL,'9780521516440'),
    (1535,'Cours de cryptographie','Gilles ZÉMOR','Cassini',2000,NULL,NULL,'9782842250201'),
    (2412,'Thèmes d''arithmétique : avec plus de 85 exercices corrigés','Olivier BORDELLÈS','Ellipses',2006,NULL,NULL,'9782729827144'),
    (3157,'A Course in Computational Algebraic Number Theory','Henri COHEN','Springer',1993,'1re édition',NULL,'9783540556404')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book WHERE subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_334 UNION SELECT prerequisite_id FROM pg_temp.edges_334
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '334 graph: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_334 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 66
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '334 graph: incomplete or cyclic graph'; END IF;
END $$;
