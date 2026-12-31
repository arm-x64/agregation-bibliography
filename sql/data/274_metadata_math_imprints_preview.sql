BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(228,'Introduction à l''informatique théorique: calculabilité & complexité','Arto SALOMAA','Armand Colin'),
(332,'Analyse (capes externe, agreg interne)','Ariel DUFETEL','Vuibert'),
(333,'Probabilités et statistiques pour l''épreuvre de modélisation à l''agrégation de mathématiques','Marie-Line CHABANOL; Jean-Jacques RUCH','Ellipses'),
(337,'Theory of formal languages with applications','Dan SIMOVICI; Richard L. TENNEY','World Scientific'),
(338,'Algèbre fondamentale - Arithmétique','Georges GRAS; Marie-Nicole GRAS','Ellipses'),
(339,'Partial differential equations.','Jeffrey RAUCH','Springer'),
(343,'Manuel de Mathématiques volume 4','Gérard DEBEAUMARCHÉ','Ellipses'),
(345,'Exercices corrigés de théorie analytique et probabiliste des nombres','Gérald TENENBAUM; Jie WU','Société Mathématique de France'),
(347,'Topologie et analyse fonctionelle','Claude WAGSCHAL','Hermann'),
(348,'Analyse mathématique','Denis CHOIMET; Hervé QUEFFÉLEC','Calvage & Mounet'),
(349,'Petit compagnon des nombres et de leurs applications','Pascal BOYER','Calvage & Mounet'),
(350,'Catastrophe et bifurcations','Michel DEMAZURE','Ellipses'),
(352,'Anneaux, corps, résultants','Félix ULMER','Ellipses'),
(356,'Control and Nonlinearity','Jean-Michel CORON','American Mathematical Society'),
(357,'Fourier Analysis','Elias M. STEIN; Rami SHAKARCHI','Princeton University Press'),
(358,'Intégration et applications','Daniel LI','Ellipses'),
(360,'Introduction to Lie Algebras and Representation Theory','James E. HUMPHREYS','Springer'),
(363,'Calcul différentiel et calcul intégral','Marc CHAPERON','Dunod'),
(366,'Special functions, Introduction to Classical Functions of Mathematical Physics','Nico M. TEMME','Wiley'),
(368,'Analyse numérique matricielle','Luca AMODEI; Jean-Pierre DEDIEU','Dunod');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1187 OR (SELECT count(*) FROM book_author)<>3788 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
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
