SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.book_record, public.authors, public.book_author, public.book_source IN SHARE MODE;
\ir 330_prior.inc
\ir 330_dependencies.inc
\ir 332_dependencies.inc
\ir 333_dependencies.inc
\ir 334_dependencies.inc
\ir 335_dependencies.inc
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 66
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '335 graph: expected 66 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (453,'Analyse complexe','Éric AMAR; Étienne MATHERON','Cassini',2020,NULL,NULL,'9782842252670'),
    (735,'Séries de Fourier et ondelettes','Jean-Pierre KAHANE; Pierre Gilles LEMARIÉ-RIEUSSET','Cassini',2016,'2e édition',NULL,'9782842251611'),
    (1018,'L''algèbre discrète de la transformée de Fourier Niveau M1','Gabriel PEYRÉ','Éditions Ellipses',2004,NULL,NULL,'2729818677'),
    (1064,'Algèbre pour la licence 3','Jean-Jacques RISLER; Pascal BOYER','Dunod',2006,NULL,NULL,'9782100494989'),
    (1077,'Fourier Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton',2003,NULL,NULL,'9780691113845'),
    (1487,'Théorie de l’intégration','Marc BRIANE; Gilles PAGÈS','Vuibert',2015,'6e édition',NULL,'9782311402261'),
    (1498,'Suites et séries numériques, suites et séries de fonctions','Mohammed EL AMRANI','Ellipses',2011,NULL,NULL,'9782729870393'),
    (1529,'Complex Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton University Press',2003,NULL,NULL,'9780691113852'),
    (1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences',2004,NULL,NULL,'9782868836816'),
    (2995,'Analyse de Fourier dans les espaces fonctionnels, niveau M1','Mohammed EL AMRANI','Ellipses',2008,NULL,NULL,'9782729839031'),
    (3003,'Cours d’analyse : Théorie des distributions et analyse de Fourier','Jean-Michel BONY','Les éditions de l’École polytechnique',2006,NULL,NULL,NULL),
    (3214,'Partial Differential Equations and Boundary-Value Problems with Applications','Mark A. PINSKY','American Mathematical Society',2011,'3e édition',NULL,'9780821868898')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book WHERE subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_335 UNION SELECT prerequisite_id FROM pg_temp.edges_335
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '335 graph: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_335 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 76
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '335 graph: incomplete or cyclic graph'; END IF;
END $$;
