BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1300,'Mathématiques tout en un pour la licence. Niveau L1','Jean-Pierre RAMIS; André WARUSFEL','Dunod',NULL,NULL),
(1301,'Mathématiques tout en un pour la licence. Niveau L2','Jean-Pierre RAMIS; André WARUSFEL','Dunod',NULL,NULL),
(1305,'Algèbre pour la licence. Groupes, anneaux, corps','Jean-Jacques RISLER; Pascal BOYER','Dunod',NULL,NULL),
(1313,'Topologie, calcul différentiel et variable complexe','Jean SAINT RAYMOND','Calvage & Mounet',NULL,NULL),
(1314,'Probabilités, analyse des données et statistique','Gilbert SAPORTA','Technip',2006,'2e édition révisée et augmentée'),
(1318,'Introduction to Numerical Analysis','Josef STOER; Roland BULIRSCH','Springer',NULL,NULL),
(1319,'Algorithms in Invariant Theory','Bernd STURMFELS','Springer',NULL,NULL),
(1328,'Groupe circulaire, rotations et quaternions','Romain VIDONNE','Ellipses',2001,NULL),
(1329,'Principes d''analyse fonctionnelle','Michel WILLEM','Cassini',NULL,NULL),
(1346,'Petit guide du calcul différentiel','François ROUVIÈRE','Cassini',NULL,NULL),
(1347,'Analyse complexe pour la licence L3','Patrice TAUVEL','Dunod',NULL,NULL);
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
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM CASE WHEN v.id=1314 THEN '2' ELSE NULL END) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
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
