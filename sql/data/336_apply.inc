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
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 76
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_332 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_333 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_334 EXCEPT TABLE public.dependency)
 OR EXISTS (TABLE pg_temp.edges_335 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '336 graph: expected 76 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (564,'Probabilités et statistiques pour l’épreuve de modélisation à l’agrégation de mathématiques','Marie-Line CHABANOL; Jean-Jacques RUCH','Ellipses',2016,NULL,NULL,'9782340013063'),
    (585,'Discrete stochastic processes and applications','Jean-François COLLET','Springer',2018,NULL,NULL,'9783319740171'),
    (676,'De l’intégration aux probabilités','Olivier GARET; Aline KURTZMANN','Ellipses',2019,'2e édition augmentée',NULL,'9782340030206'),
    (780,'Les rudiments du calcul stochastique','Sabin LESSARD','Ellipses',2023,NULL,NULL,'9782340077720'),
    (1459,'Statistique mathématique en action','Vincent RIVOIRARD; Gilles STOLTZ','Vuibert',2012,'2e édition',NULL,'9782311007206'),
    (1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences',2004,NULL,NULL,'9782868836816'),
    (1695,'Probabilités pour la licence','Marie-Cécile DARRACQ; Jean-Étienne ROMBALDI','De Boeck Supérieur',2021,'1re édition',NULL,'9782807332874'),
    (2219,'Probability: Theory and Examples','Rick DURRETT','Cambridge University Press',2019,'5th edition',NULL,'9781108473682'),
    (2220,'Probability and Measure','Patrick BILLINGSLEY','Wiley',1995,'3rd edition',NULL,'9780471007104'),
    (2221,'Probabilités : variables aléatoires, convergences, conditionnement','Yves LACROIX; Laurent MAZLIAK','Ellipses',2006,NULL,NULL,'9782729830441'),
    (2226,'Finite Markov Chains and Algorithmic Applications','Olle HÄGGSTRÖM','Cambridge University Press',2002,NULL,NULL,NULL),
    (2231,'Statistique mathématique : Master 1 et Agrégation','Benoît CADRE; Céline VIAL','Ellipses',2012,NULL,NULL,'9782729873233'),
    (3211,'Elementary Linear Algebra: Applications Version','Howard ANTON; Chris RORRES','John Wiley & Sons',2014,'11e édition',NULL,'9781118434413')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,volume,isbn
   FROM public.book WHERE subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_336 UNION SELECT prerequisite_id FROM pg_temp.edges_336
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '336 graph: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_336 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 87
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '336 graph: incomplete or cyclic graph'; END IF;
END $$;
