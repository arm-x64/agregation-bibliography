BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,old_year int,new_year int,isbn text UNIQUE,new_pub text,old_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1032,'Algorithmes efficaces en calcul formel','Alin BOSTAN; Frédéric CHYZAK; Marc GIUSTI; Romain LEBRETON; Grégoire LECERF; Bruno SALVY; Éric SCHOST',NULL,'Frédéric Chyzak',NULL,2017,'9791069909472','Frédéric Chyzak',NULL),
(1036,'Algèbre','Gilles CHRISTOL; Philippe PILIBOSSIAN; Sleiman YAMMINE','1','Ellipses',NULL,1995,'9782729845087','Ellipses',NULL),
(1037,'Algèbre','Gilles CHRISTOL; Philippe PILIBOSSIAN; Sleiman YAMMINE','2','Ellipses',NULL,1996,'9782729896898','Ellipses',NULL),
(1045,'Modélisation à l’oral de l’agrégation de calcul scientifique','Laurent DUMAS',NULL,'Ellipses',NULL,NULL,'9782729859312','Ellipses',NULL),
(1048,'Groupes et géométrie pour l’agrégation','Jean-Marc GARNIER',NULL,'Ellipses',NULL,2018,'9782340028432','Ellipses',NULL),
(1050,'Exercices corrigés posés à l’oral des ENSI','Laurent HABSIEGER; Valérie MARTEL','Tome 1 Analyse','Ellipses',NULL,NULL,'9782729886424','Ellipses',NULL),
(1058,'Nombres, mesures et géométrie','Daniel PERRIN',NULL,'Ellipses',NULL,NULL,NULL,'Cassini',NULL),
(1062,'Classical topics in complex function theory','Reinhold REMMERT',NULL,'Springer',NULL,NULL,'9780387982212','Springer',NULL),
(1065,'Newton implique Kepler','Benoît RITTAUD',NULL,'Ellipses',NULL,2017,'9782340022041','Ellipses',NULL),
(1070,'Geometry, ancient and modern','John R. SILVESTER',NULL,'Oxford Univ. Press',NULL,2001,NULL,'Oxford Univ. Press',NULL),
(1071,'Topologie et analyse','Georges SKANDALIS',NULL,'Dunod',2001,2001,'9782100045310','Dunod',NULL),
(1072,'Agrégation interne : Algèbre générale, algèbre linéaire et un peu de géométrie','Georges SKANDALIS',NULL,'Calvage & Mounet',NULL,2017,'9782916352350','Calvage & Mounet',NULL),
(1073,'Système D - Algèbre générale','Éric SOROSINA; Paul MÉTIER',NULL,'Dunod',NULL,2001,'9782100049110','Dunod',NULL),
(1074,'Enumerative combinatorics','Richard P. STANLEY','Volume I','Wadsworth & Brooks',NULL,1986,'9780534065465','Wadsworth & Brooks',NULL),
(1075,'Functional Analysis','Elias M. STEIN',NULL,'Princeton',NULL,NULL,'9780691113876','Princeton',NULL),
(1076,'Complex Analysis','Elias M. STEIN',NULL,'Princeton',NULL,2003,NULL,'Princeton',NULL),
(1077,'Fourier Analysis','Elias M. STEIN',NULL,'Princeton',NULL,2003,'9780691113845','Princeton',NULL),
(1078,'Real Analysis','Elias M. STEIN',NULL,'Princeton',NULL,2005,'9780691113869','Princeton',NULL),
(1081,'Mathématiques : Algèbre L3','Aviva SZPIRGLAS; François ARNAULT; Gilles BAILLY-MAÎTRE; Yves BENJAMIN; Philippe DU BOIS; Lionel DUCOS; Aurélien GALATEAU; Henri LOMBARDI; Cécile POIRIER; Claude QUITTÉ; Maxime REBOUT; Matthieu ROMAGNY; Julien ROQUES',NULL,'Pearson',NULL,2009,NULL,'Pearson',NULL),
(1472,'L’algèbre discrète de la transformée de Fourier','Gabriel PEYRÉ',NULL,'Ellipses',2004,2004,'9782729818678','Ellipses',NULL),
(1535,'Cours de cryptographie','Gilles ZÉMOR',NULL,'Cassini',2000,2000,'9782842250201','Cassini',NULL),
(1603,'Mathématiques pour le CAPES et l’agrégation interne','Jean DE BIASI',NULL,'Ellipses',2004,2004,'9782729818555','Ellipses',NULL),
(3049,'Analyse complexe et applications','Martine QUEFFÉLEC; Hervé QUEFFÉLEC',NULL,'Calvage & Mounet',2017,2017,'9782916352596','Calvage & Mounet',NULL);
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE roster ON COMMIT DROP AS SELECT v.id,a.author_id,2::int AS position FROM (VALUES (1075::bigint),(1076::bigint),(1077::bigint),(1078::bigint)) AS v(id) CROSS JOIN authors a JOIN book_author ba USING(author_id) WHERE a.first_name='Rami' AND a.last_name='SHAKARCHI' AND a.suffix IS NULL AND ba.book_id=357;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3861 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
DO $$
BEGIN
 IF (SELECT count(*) FROM roster)<>4 OR (SELECT count(DISTINCT id) FROM roster)<>4 OR EXISTS(SELECT FROM roster r JOIN old_credits o ON o.book_id=r.id AND (o.author_id=r.author_id OR o.position=r.position)) THEN RAISE EXCEPTION 'Roster authority or position mismatch'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn,publisher=v.new_pub FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn'-'publisher') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn'-'publisher') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3865 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF (SELECT count(*) FROM book WHERE book_id IN (1075,1076,1077,1078) AND authors='Elias M. STEIN; Rami SHAKARCHI')<>4 THEN RAISE EXCEPTION 'Unexpected roster'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;

