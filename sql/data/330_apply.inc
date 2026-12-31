-- Acquire locks in the same order as 329 and verify the two pinned CSVs.
\ir 329_manifest.inc
\ir 329_check.inc
\ir 330_prior.inc
\ir 330_dependencies.inc

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 32
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '330: expected graph 329 with active cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320 OR EXISTS (
   VALUES
    (1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences',2004,NULL,'9782868836816'),
    (1096,'Mathématiques L3 — Analyse : cours complet avec 600 tests et exercices corrigés','Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER','Pearson Éducation',2009,'1re édition (2009)','9782744073502')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '330: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_330
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 38
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '330: incomplete or cyclic graph'; END IF;
END $$;
