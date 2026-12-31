\ir 325_dependencies.inc
\ir 325_prior.inc
LOCK TABLE public.book_record, public.book_author, public.authors IN SHARE MODE;

DO $$
BEGIN
 IF (SELECT count(*) FROM pg_temp.prior_325) <> 22 OR EXISTS (
   TABLE pg_temp.prior_325
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) THEN RAISE EXCEPTION '325: missing or edited step 321-324'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2310 OR EXISTS (
   SELECT * FROM (VALUES
     (756, 'Linear Algebra', 'Serge LANG', 'Addison Wesley', 1971, '2e édition', NULL),
     (1105, 'Analyse numérique et équations différentielles', 'Jean-Pierre DEMAILLY', 'EDP Sciences', 2016, '4e édition', '9782759819263'),
     (2993, 'Analyse numérique et optimisation', 'Grégoire ALLAIRE', 'Éditions de l’École Polytechnique', 2012, '2e édition', NULL)
   ) AS editions
   EXCEPT SELECT book_id, title, authors, publisher, publication_year, edition_label, isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '325: catalogue or edition mismatch'; END IF;

 IF NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid = 'public.dependency'::regclass
   AND tgname = 'trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) OR current_setting('session_replication_role') = 'replica'
 THEN RAISE EXCEPTION '325: inactive cycle protection'; END IF;
END $$;

INSERT INTO public.dependency (book_id, prerequisite_id, kind, note)
SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_325
RETURNING book_id, prerequisite_id, kind, note;

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_closure WHERE book_id = prerequisite_id)
 THEN RAISE EXCEPTION '325: cycle in combined graph'; END IF;
END $$;
