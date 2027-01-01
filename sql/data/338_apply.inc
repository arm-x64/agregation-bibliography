SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.book_record, public.authors, public.book_author, public.book_source IN SHARE MODE;
\ir 330_prior.inc
\ir 330_dependencies.inc
\ir 332_dependencies.inc
\ir 333_dependencies.inc
\ir 334_dependencies.inc
\ir 335_dependencies.inc
\ir 336_dependencies.inc
\ir 337_dependencies.inc
\ir 338_dependencies.inc
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 99
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_335 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_336 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_337 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '338 graph: expected 99 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (453,'Analyse complexe','Éric AMAR; Étienne MATHERON','Cassini',2020,NULL,NULL,'9782842252670'),
    (557,'Formes différentielles','Henri CARTAN','Hermann',2007,NULL,NULL,'9782705667177'),
    (670,'Algebraic Topology A first course','William FULTON','Springer',1995,NULL,NULL,NULL),
    (895,'Introduction à la Géométrie hyperbolique et aux surfaces de Riemann','Ricardo SA EARP; Éric TOUBIANA','Cassini',NULL,NULL,NULL,'9782842250850'),
    (1064,'Algèbre pour la licence 3','Jean-Jacques RISLER; Pascal BOYER','Dunod',2006,NULL,NULL,'9782100494989'),
    (1104,'Petit guide de calcul différentiel à l''usage de la licence et de l''agrégation','François ROUVIÈRE','Cassini',2015,'4e édition revue et corrigée',NULL,'9782842251864'),
    (1349,'Notions de topologie : introduction aux espaces fonctionnels','Claude TISSERON','Hermann',1997,NULL,NULL,'9782705660192'),
    (1481,'Géométrie','Michèle AUDIN','EDP Sciences',2006,NULL,NULL,'9782868838834'),
    (2350,'Introduction aux variétés différentiables','Jacques LAFONTAINE','EDP Sciences',1996,NULL,NULL,'2868834558')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book WHERE subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_338 UNION SELECT prerequisite_id FROM pg_temp.edges_338
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '338 graph: catalogue or prerequisite edition mismatch'; END IF;
 IF EXISTS (SELECT FROM pg_temp.edges_338 e JOIN public.book_closure c USING (book_id,prerequisite_id))
 THEN RAISE EXCEPTION '338 graph: a proposed link is already reachable'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_338 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 107
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '338 graph: incomplete or cyclic graph'; END IF;
END $$;
