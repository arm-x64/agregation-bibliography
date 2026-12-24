BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(235,'Algèbre MPSI: cours et 700 exercices corrigés','Jean-Marie MONIER','Dunod'),
(239,'Topologie et analyse, 3ème année','Georges SKANDALIS','Dunod'),
(240,'Complex Analysis: an introduction to the theory of analytic functions','Lars V. AHLFORS','McGraw-Hill'),
(241,'Analyse  complexe','Pierre DOLBEAULT','Masson'),
(242,'Complex Proofs of Real Theorems','Peter D. LAX; Lawrence ZALCMAN','American Mathematical Society'),
(244,'Cours d''analyse','Jean-Michel BONY','Éditions de l’X'),
(245,'Espaces de Hilbert et opérateurs','François BAYEN; Christian MARGARIA','Ellipses'),
(252,'Cours de mathématiques MP-MP*','Jean VOEDTS','Ellipses'),
(253,'Cours d''algèbre','Renée ELKIK','Ellipses'),
(255,'Cours de calcul formel. Corps finis, systèmes polynomiaux, applications','Philippe SAUX PICART; Éric RANNOU','Ellipses'),
(257,'Statistique mathématique','Benoît CADRE; Céline VIAL','Ellipses'),
(260,'Distributions, analyse de Fourier et transformation de Laplace','Ahmed LESFARI','Ellipses'),
(262,'Invitation à l''algèbre','Alain JEANNERET; Daniel LINES','Cépaduès'),
(264,'Extension de Corps - Théorie de Galois','Josette CALAIS','Ellipses'),
(268,'Modules sur les anneaux commutatifs: Cours et exercices','Claude QUITTÉ; Gema-Maria DÍAZ-TOCA; Henri LOMBARDI','Calvage & Mounet'),
(273,'Exercices de probabilités','Marie COTTRELL; Valentine GENON-CATALOT; Christian DUHAMEL; Thierry MEYRE','Cassini'),
(274,'Cours d''analyse fonctionnelle','Daniel LI','Ellipses'),
(2297,'Cours de calcul formel : corps finis, systèmes polynomiaux, applications','Philippe SAUX PICART; Éric RANNOU','Ellipses'),
(2985,'Statistique mathématique','Benoît CADRE; Céline VIAL','Ellipses');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1187 OR (SELECT count(*) FROM book_author)<>3787 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publisher') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
