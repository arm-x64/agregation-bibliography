\ir 324_dependencies.inc
\ir 321_dependencies.inc
\ir 322_dependencies.inc
\ir 323_dependencies.inc
LOCK TABLE public.book_record, public.book_author, public.authors IN SHARE MODE;

DO $$
BEGIN
 IF EXISTS (
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_322
   UNION ALL SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_323
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) THEN RAISE EXCEPTION '324: missing or edited step 321, 322 or 323'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2310 OR EXISTS (
   SELECT * FROM (VALUES
     (1105, 'Analyse numérique et équations différentielles', 'Jean-Pierre DEMAILLY', 'EDP Sciences', 2016, '4e édition', '9782759819263'),
     (1693, 'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques', 'Jean-Étienne ROMBALDI', 'EDP Sciences', 2004, NULL, '9782868836816'),
     (1096, 'Mathématiques L3 — Analyse : cours complet avec 600 tests et exercices corrigés', 'Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER', 'Pearson Éducation', 2009, '1re édition (2009)', '9782744073502'),
     (2993, 'Analyse numérique et optimisation', 'Grégoire ALLAIRE', 'Éditions de l’École Polytechnique', 2012, '2e édition', NULL),
     (2037, 'Optimisation et analyse convexe : résumé de cours, exercices et problèmes corrigés', 'Jean-Baptiste HIRIART-URRUTY', 'EDP Sciences', 2009, NULL, NULL),
     (526, 'Optimisation numérique', 'Frédéric BONNANS; Jean-Charles GILBERT; Claude LEMARÉCHAL; Claudia SAGASTIZÁBAL', 'Springer', 1997, NULL, '9783540631835'),
     (3007, 'Analyse fonctionnelle : Théorie et applications', 'Haïm BRÉZIS', 'Dunod', 2005, 'Nouvelle présentation', '9782100493364')
   ) AS editions
   EXCEPT SELECT book_id, title, authors, publisher, publication_year, edition_label, isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '324: catalogue or edition mismatch'; END IF;

 IF NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid = 'public.dependency'::regclass
   AND tgname = 'trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) OR current_setting('session_replication_role') = 'replica'
 THEN RAISE EXCEPTION '324: inactive cycle protection'; END IF;
END $$;

INSERT INTO public.dependency (book_id, prerequisite_id, kind, note)
SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_324
RETURNING book_id, prerequisite_id, kind, note;

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_closure WHERE book_id = prerequisite_id)
 THEN RAISE EXCEPTION '324: cycle in combined graph'; END IF;
END $$;
