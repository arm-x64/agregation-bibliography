\ir 321_dependencies.inc
LOCK TABLE public.book_record, public.book_author, public.authors IN SHARE MODE;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.book_record) <> 2310 OR EXISTS (
   SELECT * FROM (VALUES
     (1693, 'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques', 'Jean-Étienne ROMBALDI', 'EDP Sciences', 2004, NULL, '9782868836816'),
     (1349, 'Notions de topologie : introduction aux espaces fonctionnels', 'Claude TISSERON', 'Hermann', 1997, NULL, '9782705660192'),
     (453, 'Analyse complexe', 'Éric AMAR; Étienne MATHERON', 'Cassini', 2020, NULL, '9782842252670'),
     (1487, 'Théorie de l’intégration', 'Marc BRIANE; Gilles PAGÈS', 'Vuibert', 2015, '6e édition', '9782311402261'),
     (3007, 'Analyse fonctionnelle : Théorie et applications', 'Haïm BRÉZIS', 'Dunod', 2005, 'Nouvelle présentation', '9782100493364'),
     (1629, 'Analyse réelle et complexe', 'Walter RUDIN', 'Dunod', 2009, '3e édition', '9782100534470'),
     (1078, 'Real Analysis', 'Elias M. STEIN; Rami SHAKARCHI', 'Princeton', 2005, NULL, '9780691113869')
   ) AS editions
   EXCEPT
   SELECT book_id, title, authors, publisher, publication_year, edition_label, isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '321: catalogue or edition mismatch'; END IF;

 IF NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid = 'public.dependency'::regclass
   AND tgname = 'trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) OR current_setting('session_replication_role') = 'replica'
 THEN RAISE EXCEPTION '321: inactive cycle protection'; END IF;
END $$;

-- A conflicting pair must fail the entire batch, even if its kind agrees.
INSERT INTO public.dependency (book_id, prerequisite_id, kind, note)
SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
RETURNING book_id, prerequisite_id, kind, note;

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_closure WHERE book_id = prerequisite_id)
 THEN RAISE EXCEPTION '321: cycle in combined graph'; END IF;
END $$;
