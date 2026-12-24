BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,new_pub text,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(54,'Manuel de mathématiques VOL3 Analyse et géométrie différentiel','Gérard DEBEAUMARCHÉ',NULL,'Ellipses',NULL),
(55,'Introduction à la théorie des nombres','Jean-Marie DE KONINCK; Armel MERCIER',NULL,'Modulo',NULL),
(61,'Modélisation à l''oral de l''agrégation','Laurent DUMAS',NULL,'Ellipses',NULL),
(66,'Fractal Geometry','Kenneth FALCONER',NULL,'Wiley',NULL),
(90,'Equation différentielle','Stéphane GOURMELEN',NULL,'Hermann',NULL),
(96,'Analyse numérique','Bernard HÉRON',NULL,'Dunod',NULL),
(103,'Géométrie','Yves LADEGAILLERIE',NULL,'Ellipses',NULL),
(106,'Calcul différentiel et intégral','François LAUDENBACH',NULL,'Éditions de l''École polytechnique',NULL),
(111,'Developpements d''analyse','Karine MADÈRE',NULL,'Ellipses',NULL),
(114,'Mathématiques analyse L3','Jean-Pierre MARCO',NULL,'Pearson Éducation',NULL),
(126,'Algèbre discrète et codes correcteurs','Odile PAPINI',NULL,'Springer',NULL),
(133,'Methodes numériques pour le calcul scientifique','Alfio QUARTERONI',NULL,'Springer',NULL),
(154,'Algorithmes fondamentaux','Philippe SAUX PICART',NULL,'Ellipses',NULL),
(155,'Invitation aux formes quadratiques','Clément DE SEGUINS PAZZIS',NULL,'Calvage & Mounet',NULL),
(173,'Topologie. Espaces fonctionnels','Claude TISSERON',NULL,'Hermann',NULL),
(177,'Cours de cryptographie','Gilles ZÉMOR',NULL,'Cassini',NULL),
(379,'Analyse numérique: exercices et problèmes corrigés','Bernard HÉRON; Colette PICARD; Françoise ISSARD-ROCH',NULL,'Dunod',NULL),
(1264,'Préparation à l''oral de l''agrégation : Leçons d''analyse','Karine MADÈRE',NULL,'Ellipses',NULL),
(1265,'Préparation à l''oral de l''agrégation : Développements d''analyse','Karine MADÈRE',NULL,'Ellipses',NULL),
(1266,'Préparation à l''oral de l''agrégation : Leçons d''algèbre','Karine MADÈRE',NULL,'Ellipses',NULL),
(1324,'Géométrie affine, projective, euclidienne','Claude TISSERON',NULL,'Hermann',NULL),
(1771,'Développements d’analyse : préparation à l’oral de l’Agrégation de Mathématiques','Karine MADÈRE',NULL,'Ellipses',NULL),
(1772,'Leçons d’analyse : préparation à l’oral de l’Agrégation de Mathématiques','Karine MADÈRE',NULL,'Ellipses',NULL),
(2302,'Géométrie affine projective et euclidienne','Claude TISSERON',NULL,'Hermann',NULL),
(2366,'Notions de topologie et introduction aux espaces fonctionnels : deuxième cycle','Claude TISSERON',NULL,'Hermann',NULL);
CREATE TEMP TABLE expected_roster(id bigint,position int,first_name text,last_name text,witness bigint,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO expected_roster VALUES
(96,2,'Françoise','ISSARD-ROCH',379),
(96,3,'Colette','PICARD',379),
(114,2,'Hakim','BOUMAZA',1096),
(114,3,'Benjamin','COLLAS',1096),
(114,4,'Stéphane','COLLION',1096),
(114,5,'Marie','DELLINGER',1096),
(114,6,'Zoé','FAGET',1096),
(114,7,'Laurent','LAZZARINI',1096),
(114,8,'Florent','SCHAFFHAUSER',1096),
(126,2,'Jacques','WOLFMANN',836),
(133,2,'Riccardo','SACCO',320),
(133,3,'Fausto','SALERI',320);
CREATE TEMP TABLE roster ON COMMIT DROP AS SELECT r.*,a.author_id FROM expected_roster r JOIN authors a ON a.first_name=r.first_name AND a.last_name=r.last_name AND a.suffix IS NULL;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1181 OR (SELECT count(*) FROM book_author)<>3762 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF (SELECT count(*) FROM roster)<>12 OR EXISTS(SELECT FROM roster GROUP BY id,position HAVING count(*)<>1) THEN RAISE EXCEPTION 'Roster authority count mismatch'; END IF;
 IF EXISTS(SELECT FROM roster r LEFT JOIN authors a USING(author_id) WHERE a.author_id IS NULL OR a.first_name IS DISTINCT FROM r.first_name OR a.last_name IS DISTINCT FROM r.last_name OR a.suffix IS NOT NULL OR NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=r.witness AND o.author_id=r.author_id) OR EXISTS(SELECT FROM old_credits o WHERE o.book_id=r.id AND (o.author_id=r.author_id OR o.position=r.position))) THEN RAISE EXCEPTION 'Roster authority or position mismatch'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3774 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
