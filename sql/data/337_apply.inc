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
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 87
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_335 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_336 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '337 graph: expected 87 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (453,'Analyse complexe','Éric AMAR; Étienne MATHERON','Cassini',2020,NULL,NULL,'9782842252670'),
    (570,'Analyse fonctionnelle et théorie des opérateurs','Josette CHARLES; Mostafa MBEKHTA; Hervé QUEFFÉLEC','Dunod',2010,NULL,NULL,'9782100545148'),
    (761,'Functional analysis','Peter D. LAX','Wiley',2002,NULL,NULL,'9780471556046'),
    (942,'Distributions, analyse microlocale, équations aux dérivées partielles','Claude WAGSCHAL','Hermann',2011,NULL,NULL,'9782705680817'),
    (959,'Éléments de distributions et d’ équations aux dérivées partielles','Claude ZUILY','Dunod',2002,NULL,NULL,'9782100057351'),
    (961,'Problèmes de distributions et d''équations aux dérivées partielles','Claude ZUILY','Cassini',2010,NULL,NULL,'9782842251499'),
    (1075,'Functional Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton',NULL,NULL,NULL,'9780691113876'),
    (1078,'Real Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton',2005,NULL,NULL,'9780691113869'),
    (1349,'Notions de topologie : introduction aux espaces fonctionnels','Claude TISSERON','Hermann',1997,NULL,NULL,'9782705660192'),
    (1455,'Éléments d’analyse fonctionnelle','Francis HIRSCH; Gilles LACOMBE','Dunod',2009,NULL,NULL,'9782100535941'),
    (1487,'Théorie de l’intégration','Marc BRIANE; Gilles PAGÈS','Vuibert',2015,'6e édition',NULL,'9782311402261'),
    (1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences',2004,NULL,NULL,'9782868836816'),
    (3003,'Cours d’analyse : Théorie des distributions et analyse de Fourier','Jean-Michel BONY','Les éditions de l’École polytechnique',2006,NULL,NULL,NULL),
    (3211,'Elementary Linear Algebra: Applications Version','Howard ANTON; Chris RORRES','John Wiley & Sons',2014,'11e édition',NULL,'9781118434413')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book WHERE subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_337 UNION SELECT prerequisite_id FROM pg_temp.edges_337
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '337 graph: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_337 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 99
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '337 graph: incomplete or cyclic graph'; END IF;
END $$;
