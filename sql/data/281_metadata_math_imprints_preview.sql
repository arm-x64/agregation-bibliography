BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1289,'Introduction à la géométrie des variétés différentiables','Mau Quan PHAM','Dunod'),
(1352,'Groupes de Lie','Rached MNEIMNÉ; Frédéric TESTARD','Hermann'),
(1360,'Théorie des groupes','Alain BOUVIER; Denis RICHARD','Hermann'),
(1362,'Analyse combinatoire (deux volumes)','Louis COMTET','PUF'),
(1365,'Probabilité (cours et exercices corrigés)','Hervé CARRIEU','EDP Sciences'),
(1379,'Problèmes choisis de mathématiques supérieures','Hervé GIANELLA; Romain KRUST; Franck TAÏEB; Nicolas TOSEL','Springer'),
(1380,'Réduction des endomorphismes, tableaux de Young, cône nilpotent','Rached MNEIMNÉ','Calvage & Mounet'),
(1381,'Algèbre et géométrie linéaires','Alexeï KOSTRIKIN; Youri MANIN','Cassini'),
(1382,'Linear Algebra Done Right','Sheldon AXLER','Springer'),
(1385,'Le groupe symétrique S4 et ses métamorphoses','Rached MNEIMNÉ; Alain DEBREIL','Calvage & Mounet'),
(1390,'Groups, Graphs and Trees','John MEIER','Cambridge University Press'),
(1399,'Analyse mathématique : grands théorèmes du vingtième siècle','Denis CHOIMET; Hervé QUEFFÉLEC','Calvage & Mounet'),
(1406,'Théorie des probabilités : une introduction élémentaire','Bernard CANDELPERGHER','Calvage & Mounet'),
(1407,'Probabilités, 1ère et 2ème années','Igor KORTCHEMSKI; Roger MANSUY','Vuibert'),
(1411,'Analyse complexe pour la licence','Patrice TAUVEL','Dunod'),
(1413,'Éléments d''analyse, d''algèbre et de théorie des nombres','Pierre COLMEZ','Éditions de l''École polytechnique'),
(1419,'Introduction to Geometry','Harold Scott MacDonald COXETER','Wiley'),
(1420,'Algèbre et géométries','Pascal BOYER','Calvage & Mounet'),
(1421,'Géométrie analytique classique','Jean-Denis EIDEN','Calvage & Mounet'),
(1426,'Topologie ou la géométrie du caoutchouc : 300 exercices corrigés pour le deuxième cycle','Élisabeth BURRONI; Jacques PENON','Ellipses'),
(1428,'Topologie des surfaces','André GRAMAIN','PUF'),
(1429,'A Topological Picturebook','George K. FRANCIS','Springer'),
(1430,'Topology of Surfaces','L. Christine KINSEY','Springer');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1189 OR (SELECT count(*) FROM book_author)<>3810 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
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
