BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,old_title text,credit text,old_edition text,new_title text,new_pub text,new_year int,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2257,'Exercices résolus d''algèbre du cours de mathématiques 1','Jean-Marie ARNAUDIÈS; Pierre DELEZOIDE; Henri FRAYSSE',NULL,'Exercices résolus d''algèbre du cours de mathématiques 1','Dunod',NULL,NULL),
(2258,'Cours de mathématiques, tome 1','Jean-Marie ARNAUDIÈS; Henri FRAYSSE',NULL,'Cours de mathématiques, tome 1','Dunod',NULL,NULL),
(2260,'Modules : théorie, pratique et un peu d''arithmétique','Grégory BERHUY',NULL,'Modules : théorie, pratique et un peu d''arithmétique','Calvage & Mounet',NULL,NULL),
(2261,'Mathématiques pour le CAPES et l''agrégation interne : Livre I : Algèbre','Jean DE BIASI',NULL,'Mathématiques pour le CAPES et l''agrégation interne : Livre I : Algèbre','Ellipses',NULL,NULL),
(2263,'Théorie des corps','Jean-Claude CARREGA',NULL,'Théorie des corps','Hermann',NULL,NULL),
(2268,'1001 problèmes en théorie classique des nombres','Jean-Marie DE KONINCK; Armel MERCIER',NULL,'1001 problèmes en théorie classique des nombres','Ellipses',NULL,NULL),
(2271,'Géométrie analytique','Jean-Denis EIDEN',NULL,'Géométrie analytique','Calvage & Mounet',NULL,NULL),
(2272,'Exercices d''algèbre 1 pour l''agrégation','Serge FRANCINOU; Hervé GIANELLA',NULL,'Exercices d''algèbre 1 pour l''agrégation','Masson',NULL,NULL),
(2277,'Géométrie euclidienne affine projective et anallagmatique : cours et exercices','Yves LADEGAILLERIE',NULL,'Géométrie euclidienne affine projective et anallagmatique : cours et exercices','Ellipses',NULL,NULL),
(2278,'Cours de mathématiques, tome 1','Jacqueline LELONG-FERRAND; Jean-Marie ARNAUDIÈS',NULL,'Cours de mathématiques, tome 1','Dunod',NULL,NULL),
(2280,'Leçons d''algèbre','Karine MADÈRE',NULL,'Leçons d''algèbre','Ellipses',NULL,NULL),
(2282,'Fondamentaux de géométrie pour les concours','Dany-Jack MERCIER',NULL,'Fondamentaux de géométrie pour les concours','Publibook',NULL,NULL),
(2287,'Géométrie MPSI','Jean-Marie MONIER',NULL,'Géométrie MPSI','Dunod',NULL,NULL),
(2293,'Algèbre pour la Licence 3','Jean-Jacques RISLER; Pascal BOYER',NULL,'Algèbre pour la Licence 3','Dunod',NULL,NULL),
(2304,'Géométrie élémentaire : cours et exercices','Bernard TRUFFAULT',NULL,'Géométrie élémentaire : cours et exercices','Ellipses',NULL,NULL),
(2309,'Volume 1','Gérard DEBEAUMARCHÉ',NULL,'Manuel de mathématiques, volume 1 : Analyse et géométrie différentielle','Ellipses',NULL,NULL),
(2310,'Volume 3','Gérard DEBEAUMARCHÉ',NULL,'Manuel de mathématiques, volume 3 : Analyse et géométrie différentielle','Ellipses',NULL,NULL),
(2311,'Volume 4','Gérard DEBEAUMARCHÉ',NULL,'Manuel de mathématiques, volume 4 : Algèbre et géométrie','Ellipses',NULL,NULL),
(2316,'Groupes de Lie classiques','Rached MNEIMNÉ; Frédéric TESTARD',NULL,'Groupes de Lie classiques','Hermann',NULL,NULL),
(2323,'Problèmes classiques en théorie des équations aux dérivées partielles','Rachel ABABOU-BOUMAAZ; Jacques FRANCHETEAU',NULL,'Problèmes classiques en théorie des équations aux dérivées partielles','Hermann',NULL,NULL),
(2324,'Topologie','Claude ALBERT',NULL,'Topologie','Belin',NULL,NULL),
(2331,'Statistiques','Benoît CADRE; Céline VIAL',NULL,'Statistiques','Ellipses',NULL,NULL),
(2332,'Probabilités : exercices corrigés','Hervé CARRIEU',NULL,'Probabilités : exercices corrigés','EDP Sciences',NULL,NULL),
(2334,'Algèbre : volume 1','Antoine CHAMBERT-LOIR','2e édition','Exercices de mathématiques pour l’agrégation : Analyse 1','Masson',1997,'2e édition revue et corrigée'),
(2335,'Algèbre : volume 2','Antoine CHAMBERT-LOIR',NULL,'Exercices de mathématiques pour l’agrégation : Analyse 2',NULL,NULL,NULL),
(2336,'Algèbre : volume 3','Antoine CHAMBERT-LOIR',NULL,'Exercices de mathématiques pour l’agrégation : Analyse 3','Masson',NULL,NULL),
(2337,'Distributions : théorie et problèmes','Yvonne CHOQUET-BRUHAT',NULL,'Distributions : théorie et problèmes','Masson',NULL,NULL),
(2340,'Exercices de probabilité','Marie COTTRELL; Christian DUHAMEL',NULL,'Exercices de probabilité',NULL,NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3851 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.old_title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.old_edition OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS
SELECT v.id AS book_id,a.author_id,v.position FROM (VALUES
 (2334::bigint,2,'Stéfane','FERMIGIER'),(2334,3,'Vincent','MAILLOT'),
 (2335,2,'Stéfane','FERMIGIER'),(2336,2,'Stéfane','FERMIGIER'),
 (2340,3,'Valentine','GENON-CATALOT')
) v(id,position,first_name,last_name) JOIN authors a USING(first_name,last_name) WHERE a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>5 OR (SELECT count(DISTINCT (book_id,position)) FROM new_credits)<>5 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE book_record b SET additional_authors=CASE WHEN v.id=2340 THEN true ELSE b.additional_authors END,title=v.new_title,publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'title'-'publisher'-'publication_year'-'edition_label'-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'title'-'publisher'-'publication_year'-'edition_label'-'additional_authors') OR b.additional_authors IS DISTINCT FROM (s.additional_authors OR b.book_id=2340) OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.title IS DISTINCT FROM v.new_title OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3856 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;

