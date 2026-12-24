BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,old_title text,credit text,old_pub text,old_edition text,old_volume text,new_title text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(373,'Algèbre 3','François ARNAULT; Gilles BAILLY-MAÎTRE; Yves BENJAMIN; Philippe DU BOIS; Lionel DUCOS; Aurélien GALATEAU; Henri LOMBARDI; Cécile POIRIER; Claude QUITTÉ; Maxime REBOUT; Matthieu ROMAGNY; Julien ROQUES',NULL,NULL,NULL,'Algèbre 3','Pearson'),
(421,'Exercices corrigés des probabilités','Jean-Pierre ANSEL',NULL,NULL,NULL,'Exercices corrigés des probabilités','Ellipses'),
(488,'Analyse numérique','Jacques BARANGER','Hermann BARBE Ph.',NULL,NULL,'Analyse numérique','Hermann'),
(518,'Oxford Science Publications','Norman L. BIGGS',NULL,NULL,NULL,'Discrete mathematics','Oxford Science Publications'),
(605,'Analyse numérique et équations différentielles','Jean-Pierre DEMAILLY',NULL,NULL,NULL,'Analyse numérique et équations différentielles','PU Grenoble'),
(691,'Cours de mathématiques spéciales','Bernard GOSTIAUX','PUF Iste',NULL,'Tome 1- Algèbre','Cours de mathématiques spéciales','PUF'),
(692,'Cours de mathématiques spéciales','Bernard GOSTIAUX','PUF Iste',NULL,'Tome 2- Topologie et analyse réelle','Cours de mathématiques spéciales','PUF'),
(693,'Cours de mathématiques spéciales','Bernard GOSTIAUX','PUF Iste',NULL,'Tome 3- Analyse fonctionnelle et calcul différentiel','Cours de mathématiques spéciales','PUF'),
(694,'Cours de mathématiques spéciales','Bernard GOSTIAUX','PUF Iste',NULL,'Tome 4- Géométrie affine et métrique','Cours de mathématiques spéciales','PUF'),
(695,'Cours de mathématiques spéciales','Bernard GOSTIAUX','PUF Iste',NULL,'Tome 5- Géométrie : arcs et nappes','Cours de mathématiques spéciales','PUF'),
(696,'Mathématiques pour la modélisation et le calcul scientifique','Thierry GOUDON',NULL,NULL,NULL,'Mathématiques pour la modélisation et le calcul scientifique','ISTE'),
(1136,'Un max de math','Maxime ZAVIDOVIQUE',NULL,NULL,NULL,'Un max de math','Calvage & Mounet'),
(1139,'Thèmes de géométrie. Groupes en situation géométrique','Michel ALESSANDRI',NULL,NULL,NULL,'Thèmes de géométrie. Groupes en situation géométrique','Dunod'),
(1145,'Groupes, algèbres et géométrie. Tome 1','Jean-Marie ARNAUDIÈS; José BERTIN',NULL,NULL,NULL,'Groupes, algèbres et géométrie. Tome 1','Ellipses'),
(1151,'Espaces de Hilbert et opérateurs. Tome 2','François BAYEN; Christian MARGARIA',NULL,NULL,NULL,'Espaces de Hilbert et opérateurs. Tome 2','Ellipses'),
(1153,'Calcul différentiel et équations différentielles. Cours et exercices corrigés','Sylvie BENZONI-GAVAGE',NULL,'2',NULL,'Calcul différentiel et équations différentielles. Cours et exercices corrigés','Dunod'),
(1158,'La planète R. Voyage au pays des nombres réels','Hassan BOUALEM; Robert BROUZET',NULL,NULL,NULL,'La planète R. Voyage au pays des nombres réels','Dunod'),
(1159,'Processus stochastiques et applications. Problèmes et exercices','Nicolas BOULEAU',NULL,NULL,NULL,'Processus stochastiques et applications. Problèmes et exercices','Hermann'),
(1161,'Géométrie des courbes et des surfaces','Jean-Marc BRAEMER; Yvan KERBRAT',NULL,NULL,NULL,'Géométrie des courbes et des surfaces','Hermann'),
(1162,'Initiation aux probabilités et aux chaînes de Markov','Pierre BRÉMAUD',NULL,NULL,NULL,'Initiation aux probabilités et aux chaînes de Markov','Springer'),
(1777,'Maths L3, Algèbre : cours complet avec 400 tests et exercices corrigés','Aviva SZPIRGLAS',NULL,NULL,NULL,'Maths L3, Algèbre : cours complet avec 400 tests et exercices corrigés','Pearson');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1187 OR (SELECT count(*) FROM book_author)<>3788 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.old_title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.volume IS DISTINCT FROM v.old_volume OR b.edition_label IS DISTINCT FROM v.old_edition OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1640) IS DISTINCT FROM ARRAY[922,33,55,1051,1060,1061,1062,597,1063,767,1064,1065,1066]::bigint[] OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1985) IS DISTINCT FROM ARRAY[922,33,55,1051,1060,1061,1062,597,1063,767,1064,1065,1066]::bigint[] OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=373) IS DISTINCT FROM ARRAY[33,55,1051,1060,1061,1062,597,1063,767,1064,1065,1066]::bigint[] OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1777) IS DISTINCT FROM ARRAY[922]::bigint[] THEN RAISE EXCEPTION 'Pearson roster mismatch'; END IF;
 IF (SELECT count(*) FROM book_author WHERE author_id=26)<>1 OR NOT EXISTS(SELECT FROM book_author WHERE author_id=26 AND book_id=421 AND position=1) OR NOT EXISTS(SELECT FROM authors WHERE author_id=26 AND first_name='Jean-Pierre' AND last_name='ANSEL' AND suffix IS NULL) OR EXISTS(SELECT FROM authors WHERE last_name ILIKE 'DUCEL' OR (last_name ILIKE 'ANSEL' AND author_id<>26)) THEN RAISE EXCEPTION 'Ansel/Ducel authority mismatch'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) VALUES ('Yves','DUCEL') RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
UPDATE authors SET first_name='Jean-Pascal' WHERE author_id=26;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS
SELECT 1777::bigint AS book_id,author_id,position FROM old_credits WHERE book_id=1640 AND position>1
UNION ALL SELECT 373,922,13
UNION ALL SELECT 421,author_id,2 FROM inserted_authors;
DO $$ BEGIN
 IF (SELECT count(*) FROM new_credits)<>14 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected credit additions'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,title=v.new_title FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'title') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'title') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.title IS DISTINCT FROM v.new_title) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM authors)<>1188 OR EXISTS(SELECT * FROM old_authors WHERE author_id<>26 EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors WHERE author_id<>26 EXCEPT (SELECT * FROM old_authors WHERE author_id<>26 UNION ALL SELECT * FROM inserted_authors)) OR NOT EXISTS(SELECT FROM authors a JOIN old_authors o USING(author_id) WHERE a.author_id=26 AND a.first_name='Jean-Pascal' AND (to_jsonb(a)-'first_name')=(to_jsonb(o)-'first_name')) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3802 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,volume FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
