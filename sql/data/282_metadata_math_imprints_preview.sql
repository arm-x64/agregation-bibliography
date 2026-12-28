BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1431,'Using the Borsuk-Ulam Theorem','Jiří MATOUŠEK','Springer',NULL,NULL),
(1434,'Topology','Klaus JÄNICH','Springer',NULL,NULL),
(1438,'Souvenirs sur Sofia Kovalevskaya','Michèle AUDIN','Calvage & Mounet',2008,NULL),
(1439,'Abrégé d''histoire des mathématiques','Jean DIEUDONNÉ','Hermann',NULL,NULL),
(1538,'Mathématiques L3 : Algèbre','François ARNAULT; Gilles BAILLY-MAÎTRE; Yves BENJAMIN; Philippe DU BOIS; Lionel DUCOS; Aurélien GALATEAU; Henri LOMBARDI; Cécile POIRIER; Claude QUITTÉ; Maxime REBOUT; Matthieu ROMAGNY; Julien ROQUES','Pearson Education',NULL,NULL),
(1543,'Algèbre pour la Licence 3 : Groupes, anneaux, corps','Pascal BOYER; Jean-Jacques RISLER','Dunod',NULL,NULL),
(1551,'Introduction à la logique : théorie de la démonstration','René DAVID; Karim NOUR; Christophe RAFFALLI','Dunod',NULL,NULL),
(1555,'Analytic Combinatorics','Philippe FLAJOLET; Robert SEDGEWICK','Cambridge University Press',NULL,NULL),
(1562,'Algèbre. 2ème','Xavier GOURDON','Ellipses',2009,'2e édition'),
(1563,'Analyse. 2ème','Xavier GOURDON','Ellipses',2008,'2e édition'),
(1564,'Algèbre linéaire. 4ème','Joseph GRIFONE','Cépaduès',2011,'4e édition'),
(1571,'Introduction à la théorie des groupes de Lie classiques','Rached MNEIMNÉ; Frédéric TESTARD','Hermann',NULL,NULL),
(1574,'Analyse pour l’agrégation. 4ème','Hervé QUEFFÉLEC; Claude ZUILY','Dunod',2013,'4e édition'),
(1576,'Petit guide de calcul différentiel à l’usage de la licence et de l’agrégation. 3ème','François ROUVIÈRE','Cassini',2009,'3e édition'),
(1577,'Analyse réelle et complexe. 3ème','Walter RUDIN','Dunod',NULL,'3e édition'),
(1585,'Formal Semantics of Programming Languages','Glynn WINSKEL','MIT Press',NULL,NULL),
(1733,'Contre-exemples en mathématiques','Bertrand HAUCHECORNE','Ellipses',NULL,NULL);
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
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
