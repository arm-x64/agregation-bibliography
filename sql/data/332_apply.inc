SET LOCAL search_path = pg_catalog, public, pg_temp;
SET LOCAL lock_timeout = '5s';
LOCK TABLE public.book_record, public.authors, public.book_author, public.book_source IN SHARE MODE;
\ir 330_prior.inc
\ir 330_dependencies.inc
\ir 332_dependencies.inc
DO $$
BEGIN
 IF current_setting('server_version_num')::integer / 10000 <> 17
 OR (SELECT count(*) FROM public.dependency) <> 38
 OR EXISTS (TABLE pg_temp.edges_330 EXCEPT TABLE public.dependency)
 OR NOT EXISTS (
   SELECT FROM pg_trigger WHERE tgrelid='public.dependency'::regclass
   AND tgname='trg_prevent_dependency_cycles' AND tgenabled IN ('O','A')
 ) THEN RAISE EXCEPTION '332 graph: expected 38 exact prior dependencies with cycle protection'; END IF;

 IF (SELECT count(*) FROM public.book_record) <> 2320
 OR (SELECT count(*) FROM public.book_source) <> 3221
 OR EXISTS (
   VALUES
    (671,'Matrices, géométrie, algèbre linéaire','Pierre GABRIEL','Cassini',2001,NULL,'9782842250188'),
    (738,'Un bref aperçu de la géométrie projective','Benoît KLOECKNER','Calvage & Mounet',2012,NULL,'9782916352206'),
    (833,'Differential Geometry and Its Applications','John OPREA','Prentice hall',1997,'1re édition','9780133407389'),
    (1096,'Mathématiques L3 — Analyse : cours complet avec 600 tests et exercices corrigés','Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER','Pearson Éducation',2009,'1re édition (2009)','9782744073502'),
    (1104,'Petit guide de calcul différentiel à l''usage de la licence et de l''agrégation','François ROUVIÈRE','Cassini',2015,'4e édition revue et corrigée','9782842251864'),
    (1349,'Notions de topologie : introduction aux espaces fonctionnels','Claude TISSERON','Hermann',1997,NULL,'9782705660192'),
    (1481,'Géométrie','Michèle AUDIN','EDP Sciences',2006,NULL,'9782868838834'),
    (2350,'Introduction aux variétés différentiables','Jacques LAFONTAINE','EDP Sciences',1996,NULL,'2868834558'),
    (3115,'Topology from the Differentiable Viewpoint','John W. MILNOR','Princeton',1997,'Revised reprint','9780691048338')
   EXCEPT SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn
   FROM public.book WHERE volume IS NULL AND subtitle IS NULL
 ) OR EXISTS (
   SELECT book_id FROM pg_temp.edges_332 UNION SELECT prerequisite_id FROM pg_temp.edges_332
   EXCEPT SELECT book_id FROM public.book_source
 ) THEN RAISE EXCEPTION '332 graph: catalogue or prerequisite edition mismatch'; END IF;
END $$;

INSERT INTO public.dependency (book_id,prerequisite_id,kind,note)
SELECT book_id,prerequisite_id,kind,note FROM pg_temp.edges_332 ORDER BY book_id,prerequisite_id
RETURNING book_id,prerequisite_id,kind,note;

DO $$
BEGIN
 IF (SELECT count(*) FROM public.dependency) <> 46
 OR EXISTS (SELECT FROM public.book_closure WHERE book_id=prerequisite_id)
 THEN RAISE EXCEPTION '332 graph: incomplete or cyclic graph'; END IF;
END $$;
