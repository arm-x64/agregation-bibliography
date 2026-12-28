\ir 322_dependencies.inc
-- Reuse the original six rows as a precondition. Other dependencies are allowed.
\ir 321_dependencies.inc
LOCK TABLE public.book_record, public.book_author, public.authors IN SHARE MODE;

DO $$
BEGIN
 IF EXISTS (
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) THEN RAISE EXCEPTION '322: missing or edited step 321'; END IF;

 -- EXCEPT compares NULLs as equal. In particular 756 has no ISBN in the archive.
 IF (SELECT count(*) FROM public.book_record) <> 2310 OR EXISTS (
   SELECT * FROM (VALUES
     (2412, 'Thèmes d''arithmétique : avec plus de 85 exercices corrigés', 'Olivier BORDELLÈS', 'Ellipses', 2006, NULL, '9782729827144'),
     (1064, 'Algèbre pour la licence 3', 'Jean-Jacques RISLER; Pascal BOYER', 'Dunod', 2006, NULL, '9782100494989'),
     (756, 'Linear Algebra', 'Serge LANG', 'Addison Wesley', 1971, '2e édition', NULL),
     (3089, 'Algebra', 'Serge LANG', 'Springer', 2002, 'Revised 3rd ed.', '9780387953854'),
     (3097, 'A Classical Introduction to Modern Number Theory', 'Kenneth IRELAND; Michael ROSEN', 'Springer', 1990, '2nd ed.', '9780387973296'),
     (453, 'Analyse complexe', 'Éric AMAR; Étienne MATHERON', 'Cassini', 2020, NULL, '9782842252670')
   ) AS editions
   EXCEPT
   SELECT book_id, title, authors, publisher, publication_year, edition_label, isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '322: catalogue or edition mismatch'; END IF;

 IF NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid = 'public.dependency'::regclass
   AND tgname = 'trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) OR current_setting('session_replication_role') = 'replica'
 THEN RAISE EXCEPTION '322: inactive cycle protection'; END IF;
END $$;

-- Conflicting pairs fail atomically. Never replace a reader's existing edge.
INSERT INTO public.dependency (book_id, prerequisite_id, kind, note)
SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_322
RETURNING book_id, prerequisite_id, kind, note;

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_closure WHERE book_id = prerequisite_id)
 THEN RAISE EXCEPTION '322: cycle in combined graph'; END IF;
END $$;
