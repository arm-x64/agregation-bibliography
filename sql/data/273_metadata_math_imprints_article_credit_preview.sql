BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(280,'Topologie générale et analyse fonctionnelle','Laurent SCHWARTZ','Hermann'),
(281,'Algèbre à l''agrégation','Lucie JACQUET-MALO','Ellipses'),
(283,'Foundations for Programming Languages','John C. MITCHELL','MIT Press'),
(284,'Semantics with Applications: An Appetizer','Hanne Riis NIELSON; Flemming NIELSON','Springer'),
(289,'Calcul différentiel (ellipses)','Gilles CHRISTOL; Anne COT; Charles-Michel MARLE','Ellipses'),
(291,'Théorie des probabilités','Bernard CANDELPERGHER','Calvage & Mounet'),
(292,'Nouvelles histoires hédonistes de groupes et géométries','Philippe CALDERO; Jérôme GERMONI','Calvage & Mounet'),
(293,'Arithmétique','François LIRET','Dunod'),
(296,'Analyse complexe et applications','Martine QUEFFÉLEC; Hervé QUEFFÉLEC','Calvage & Mounet'),
(297,'Agrégation interne: Algèbre générale, algèbre linéaire et un peu de géométrie','Georges SKANDALIS','Calvage & Mounet'),
(298,'Algèbre : le grand combat: Cours et exercices','Grégory BERHUY','Calvage & Mounet'),
(300,'Mathématiques pour le CAPES et l''Agrégation Interne','Jean DE BIASI','Ellipses'),
(301,'Lectures on the Curry-Howard Isomorphism','Morten Heine SØRENSEN; Paweł URZYCZYN','Elsevier'),
(302,'A Guide to Algorithm Design: Paradigms, Methods, and Complexity Analysis','Anne BENOÎT; Yves ROBERT; Frédéric VIVIEN','CRC Press'),
(304,'Classical Recursion Theory','Piergiorgio ODIFREDDI','North-Holland'),
(307,'Les fonctions spéciales vues par les problèmes, 517.5','Roland GROUX; Philippe SOULAT','Cépaduès'),
(308,'Algèbre et calcul formel','Loïc FOISSY; Alain NINET','Ellipses'),
(310,'Ramsey theory on the integers','Bruce LANDMAN; Aaron ROBERTSON','American Mathematical Society'),
(311,'L''essentiel en théorie des probabilités','Jean JACOD; Philip PROTTER','Cassini'),
(315,'La géométrie des nombres complexes','Jean TRIGNAN','Bréal'),
(316,'Carnet de voyage en Algébrie','Philippe CALDERO; Marie PERONNIER','Calvage & Mounet'),
(320,'Méthodes numériques : Algorithmes, analyse et applications','Alfio QUARTERONI; Riccardo SACCO; Fausto SALERI','Springer'),
(322,'Géométrie élémentaire','Bernard TRUFFAULT','Ellipses'),
(327,'Calcul infinitésimal','Jean-Marc GARNIER','Ellipses'),
(1326,'Géométrie des nombres complexes','Jean TRIGNAN','Bréal'),
(1327,'Constructions géométriques et courbes remarquables','Jean TRIGNAN','Vuibert');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE roster ON COMMIT DROP AS
SELECT 903::bigint AS book_id,author_id,2 AS position FROM authors
WHERE first_name='Éric' AND last_name='RANNOU' AND suffix IS NULL;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1187 OR (SELECT count(*) FROM book_author)<>3787 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=903 AND title='Cours de calcul formel : Corps finis, systèmes polynomiaux- Applications' AND authors='Philippe SAUX PICART' AND publisher='Ellipses' AND isbn IS NULL AND publication_year IS NULL AND edition_label IS NULL) OR (SELECT count(*) FROM roster)<>1 OR EXISTS(SELECT FROM roster r WHERE NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=255 AND o.author_id=r.author_id) OR EXISTS(SELECT FROM old_credits o WHERE o.book_id=r.book_id AND (o.author_id=r.author_id OR o.position=r.position))) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=247 AND title='Les isomorphismes exceptionnels entre groupes finis.' AND authors='Jean DIEUDONNÉ' AND publisher IS NULL AND publication_year IS NULL AND isbn IS NULL AND edition_label IS NULL) THEN RAISE EXCEPTION 'Article precondition failed'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM roster;
UPDATE book_record SET title='Les isomorphismes exceptionnels entre les groupes classiques finis',publication_year=1954,notes=concat_ws(E'\n',notes,'Article, Canadian Journal of Mathematics 6 (1954), pp. 305–315, DOI 10.4153/CJM-1954-029-0. Section 3 gives the isomorphism cited in Agreg-maths development 241. Original short citation retained; no ISBN or book publisher inferred.') WHERE book_id=247;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE
 CASE WHEN s.book_id=247 THEN (to_jsonb(s)-'title'-'publication_year'-'notes') IS DISTINCT FROM (to_jsonb(b)-'title'-'publication_year'-'notes')
 WHEN EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) THEN (to_jsonb(s)-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publisher')
 ELSE to_jsonb(s) IS DISTINCT FROM to_jsonb(b) END) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF NOT EXISTS(SELECT FROM book_record b JOIN old_books s USING(book_id) WHERE b.book_id=247 AND b.title='Les isomorphismes exceptionnels entre les groupes classiques finis' AND b.publication_year=1954 AND b.notes=concat_ws(E'\n',s.notes,'Article, Canadian Journal of Mathematics 6 (1954), pp. 305–315, DOI 10.4153/CJM-1954-029-0. Section 3 gives the isomorphism cited in Agreg-maths development 241. Original short citation retained; no ISBN or book publisher inferred.')) THEN RAISE EXCEPTION 'Article correction failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3788 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT book_id,author_id,position FROM roster)) OR EXISTS(SELECT * FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,notes FROM book WHERE book_id IN (SELECT id FROM review_target) OR book_id IN (247,903) ORDER BY book_id;
ROLLBACK;
