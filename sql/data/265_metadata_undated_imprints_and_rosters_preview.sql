BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,new_pub text,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(63,'Fourier Series and integrals','Harry DYM; Henry P. MCKEAN',NULL,'Academic Press',NULL),
(79,'Algèbre et géométrie','Jean FRESNEL; Michel MATIGNON',NULL,'Hermann',NULL),
(91,'Théorie de Galois','Ivan GOZARD',NULL,'Ellipses',NULL),
(94,'Topologie générale et espaces normés','Nawfal EL HAGE HASSAN',NULL,'Dunod',NULL),
(101,'Complex Algebraic Curves','Frances KIRWAN',NULL,'Cambridge University Press',NULL),
(119,'Elementary methods in number theory','Melvyn B. NATHANSON',NULL,'Springer',NULL),
(121,'Markov chains','James R. NORRIS',NULL,'Cambridge University Press',NULL),
(130,'Algèbre discrète de la transformée de Fourier','Gabriel PEYRÉ',NULL,'Ellipses',NULL),
(172,'Les maths pour l''agreg','Olivier TEYTAUD',NULL,'Dunod',NULL),
(341,'131 Développements pour l’oral','Didier LESESVRE; Pierre MONTAGNON; Pierre LE BARBENCHON; Théo PIERRON',NULL,'Dunod',NULL),
(378,'Analyse fonctionnelle','Gilles LACOMBE; Pascal MASSAT',NULL,'Dunod',NULL),
(399,'Anneaux','Jean FRESNEL',NULL,'Hermann',NULL),
(1152,'Objectif Agrégation Mathématiques','Vincent BECK; Jérôme MALICK; Gabriel PEYRÉ',NULL,'H&K',NULL),
(1222,'Algèbre des matrices','Jean FRESNEL',NULL,'Hermann',NULL),
(1224,'Algèbre et géométrie. Un recueil d''exercices','Jean FRESNEL',NULL,'Hermann',NULL),
(1225,'Espaces quadratiques, euclidiens, hermitiens','Jean FRESNEL',NULL,'Hermann',NULL),
(1234,'Théorie de Galois','Ivan GOZARD',NULL,'Ellipses',NULL),
(1542,'Objectif Agrégation. 2ème','Vincent BECK; Jérôme MALICK; Gabriel PEYRÉ',NULL,'H&K','2e édition'),
(1728,'131 développements','Pierre LE BARBENCHON; Didier LESESVRE; Théo PIERRON; Pierre MONTAGNON',2020,'Dunod',NULL),
(1759,'Eléments d’analyse fonctionnelle (exercices corrigés)','Gilles LACOMBE; Pascal MASSAT',NULL,'Dunod',NULL),
(1944,'131 développements pour l’oral : agrégation externe, mathématiques-informatique','Didier LESESVRE; Pierre MONTAGNON; Pierre LE BARBENCHON',2020,'Dunod',NULL),
(2290,'L''algèbre discrète et la transformée de Fourier','Gabriel PEYRÉ',NULL,'Ellipses',NULL);
CREATE TEMP TABLE roster(id bigint,position int,author_id bigint,first_name text,last_name text,witness bigint,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster VALUES
(172,2,27,'Christophe','ANTONINI',924),(172,3,123,'Pierre','BORGNAT',924),(172,4,200,'Annie','CHÂTEAU',924),(172,5,561,'Édouard','LEBEAU',924),
(1224,2,629,'Michel','MATIGNON',79),(1944,4,742,'Théo','PIERRON',341);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3739 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster r LEFT JOIN authors a USING(author_id) WHERE a.author_id IS NULL OR a.first_name IS DISTINCT FROM r.first_name OR a.last_name IS DISTINCT FROM r.last_name OR a.suffix IS NOT NULL OR NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=r.witness AND o.author_id=r.author_id) OR EXISTS(SELECT FROM old_credits o WHERE o.book_id=r.id AND (o.author_id=r.author_id OR o.position=r.position))) THEN RAISE EXCEPTION 'Roster authority or position mismatch'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3745 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
