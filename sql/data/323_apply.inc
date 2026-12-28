\ir 323_dependencies.inc
\ir 321_dependencies.inc
\ir 322_dependencies.inc
LOCK TABLE public.book_record, public.book_author, public.authors IN SHARE MODE;

DO $$
BEGIN
 IF EXISTS (
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_321
   UNION ALL
   SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_322
   EXCEPT SELECT book_id, prerequisite_id, kind, note FROM public.dependency
 ) THEN RAISE EXCEPTION '323: missing or edited step 321 or 322'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2310 OR EXISTS (
   SELECT * FROM (VALUES
     (529, 'Graphes et combinatoire', 'Francette BORIES-LONGUET; Jorge Luis RAMÍREZ ALFONSÍN', 'Ellipses', 2015, NULL, '9782340005402'),
     (1695, 'Probabilités pour la licence', 'Marie-Cécile DARRACQ; Jean-Étienne ROMBALDI', 'De Boeck Supérieur', 2021, '1re édition', '9782807332874'),
     (2231, 'Statistique mathématique : Master 1 et Agrégation', 'Benoît CADRE; Céline VIAL', 'Ellipses', 2012, NULL, '9782729873233'),
     (2220, 'Probability and Measure', 'Patrick BILLINGSLEY', 'Wiley', 1995, '3rd edition', '9780471007104'),
     (1693, 'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques', 'Jean-Étienne ROMBALDI', 'EDP Sciences', 2004, NULL, '9782868836816'),
     (1030, 'Mathematical Statistics: Basic Ideas and Selected Topics', 'Peter J. BICKEL; Kjell A. DOKSUM', 'Prentice Hall', 1977, '1re édition', '9780135641477')
   ) AS editions
   EXCEPT
   SELECT book_id, title, authors, publisher, publication_year, edition_label, isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) THEN RAISE EXCEPTION '323: catalogue or edition mismatch'; END IF;

 IF NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid = 'public.dependency'::regclass
   AND tgname = 'trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) OR current_setting('session_replication_role') = 'replica'
 THEN RAISE EXCEPTION '323: inactive cycle protection'; END IF;
END $$;

INSERT INTO public.dependency (book_id, prerequisite_id, kind, note)
SELECT book_id, prerequisite_id, kind, note FROM pg_temp.edges_323
RETURNING book_id, prerequisite_id, kind, note;

DO $$
BEGIN
 IF EXISTS (SELECT FROM public.book_closure WHERE book_id = prerequisite_id)
 THEN RAISE EXCEPTION '323: cycle in combined graph'; END IF;
END $$;
