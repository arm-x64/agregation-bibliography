\ir 327_dependencies.inc
\ir 325_prior.inc
\ir 325_dependencies.inc
LOCK TABLE public.book_record, public.authors, public.book_author,
 public.book_source, public.import_row, public.import_batch IN SHARE MODE;

DO $$
BEGIN
 IF current_setting('server_version_num')::int / 10000 <> 17
 OR current_setting('session_replication_role') = 'replica'
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '327: expected PostgreSQL 17 with active cycle protection'; END IF;

 IF (SELECT count(*) FROM pg_temp.prior_325) <> 22
 OR (SELECT count(*) FROM pg_temp.edges_325) <> 2
 OR EXISTS (
   TABLE pg_temp.prior_325
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_325
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) THEN RAISE EXCEPTION '327: missing or edited step 321-325'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2316 OR EXISTS (
   SELECT * FROM (VALUES
    (1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences',2004,NULL,'9782868836816'),
    (1096,'Mathématiques L3 — Analyse : cours complet avec 600 tests et exercices corrigés','Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER','Pearson Éducation',2009,'1re édition (2009)','9782744073502'),
    (3205,'Introduction to Linear Algebra','Gilbert STRANG','Wellesley-Cambridge Press',2016,'5e édition','9780980232776'),
    (3206,'Linear Algebra and Its Applications','David C. LAY; Steven R. LAY; Judi J. MCDONALD','Pearson',2016,'5e édition','9780321982384'),
    (3207,'Elementary Differential Equations and Boundary Value Problems','William E. BOYCE; Richard C. DIPRIMA','John Wiley & Sons',2012,'10e édition','9780470458310'),
    (3208,'Fundamentals of Differential Equations','R. Kent NAGLE; Edward B. SAFF; Arthur David SNIDER','Pearson',2017,'9e édition','9780321977069'),
    (3209,'Partial Differential Equations for Scientists and Engineers','Stanley J. FARLOW','Dover Publications',1993,'Réédition de Wiley, 1982','9780486676203'),
    (3210,'Partial Differential Equations: An Introduction','Walter A. STRAUSS','John Wiley & Sons',2008,'2e édition','9780470054567')
   ) AS editions
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '327: catalogue or edition mismatch'; END IF;

 IF EXISTS (
   VALUES (3205,'Z51'),(3206,'Z52'),(3207,'Z55'),(3208,'Z57'),(3209,'L2'),(3210,'L3')
   EXCEPT SELECT book_id,raw_data->>'repere' FROM public.book_source
   JOIN public.import_row USING(import_row_id) JOIN public.import_batch USING(batch_id)
   JOIN public.book_record USING(book_id)
   WHERE batch_id='ce024326-c386-43fb-b64d-13e54b804326'
     AND raw_data->>'isbn_13'=isbn AND raw_data->>'confiance_oeuvre'='Forte'
 ) THEN RAISE EXCEPTION '327: missing or inconsistent 326 source'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_327
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '327: cycle in combined graph'; END IF;
END $$;
