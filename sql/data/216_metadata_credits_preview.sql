BEGIN;
CREATE TEMP TABLE author_review(id bigint, position int, first_name text, last_name text, expected_title text, PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO author_review VALUES
(1087,1,'Jean-Étienne','ROMBALDI','Mathématiques pour l’agrégation externe – Analyse'),
(1088,1,'Walter','APPEL','Mathématiques pour l’agrégation externe – Probabilités'),
(1090,1,'Daniel','LI','Cours d’analyse fonctionnelle – Avec 200 exercices corrigés'),
(1091,1,'Jean-Étienne','ROMBALDI','Mathématiques pour l’agrégation – Algèbre et géométrie'),
(1094,1,'Julien','ROUYER','Agrégation de mathématiques – 10 ans d’annales avec corrigés détaillés de questions fondamentales'),
(1094,2,'Valentin','MASSICOT','Agrégation de mathématiques – 10 ans d’annales avec corrigés détaillés de questions fondamentales'),
(1095,1,'Adrien','FONTAINE','Maths Agrégation interne – Annales corrigées et commentées'),
(1095,2,'Alexandre','GÉLIN','Maths Agrégation interne – Annales corrigées et commentées'),
(1095,3,'Axel','ROGUE','Maths Agrégation interne – Annales corrigées et commentées'),
(1663,1,'Karine','MADÈRE','Leçons d''algèbre : préparation à l''oral de l''agrégation'),
(1691,1,'Karine','MADÈRE','Développements d''analyse : préparation à l''oral de l''agrégation'),
(1670,1,'Éric','SOROSINA','Analyse : la bonne méthode au bon moment !'),
(1687,1,'Éric','SOROSINA','Algèbre et géométrie : la bonne méthode au bon moment !');
CREATE TEMP TABLE field_review(id bigint PRIMARY KEY, title text, isbn text, old_publisher text, new_publisher text, old_year int, new_year int, old_edition text, new_edition text) ON COMMIT DROP;
INSERT INTO field_review VALUES
(1663,'Leçons d''algèbre : préparation à l''oral de l''agrégation',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1691,'Développements d''analyse : préparation à l''oral de l''agrégation',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1670,'Analyse : la bonne méthode au bon moment !',NULL,NULL,'Ediscience',NULL,NULL,NULL,NULL),
(2190,'Modélisation mathématique: un autre regard (recueil de textes d’agrégation)','9783540431367','Springer','Springer',NULL,2002,'Éditeur scientifique: A. Lichnevsky','Éditeur scientifique: A. Lichnevsky'),
(2339,'Suites et séries','213037347X',NULL,'PUF',NULL,NULL,NULL,NULL),
(2350,'Introduction aux variétés différentiables','2868834558',NULL,'EDP Sciences',NULL,1996,NULL,NULL),
(2371,'Distributions et équations aux dérivées partielles : exercices corrigés','2705660399','Hermann','Hermann',NULL,1986,NULL,'Nouvelle édition revue et augmentée');
CREATE TEMP TABLE before_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE before_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE before_protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR
    (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR
    NOT EXISTS (SELECT FROM book_record WHERE book_id=735 AND isbn='9782842251611')
 THEN RAISE EXCEPTION 'Unexpected reviewed catalogue checkpoint'; END IF;
 IF EXISTS (SELECT FROM author_review v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.expected_title OR b.unresolved_authors IS NOT NULL OR b.additional_authors OR EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id))
 THEN RAISE EXCEPTION 'Credit target not blank or title mismatch'; END IF;
 IF EXISTS(SELECT FROM author_review v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)<>1)
 THEN RAISE EXCEPTION 'Missing or ambiguous exact-name author authority'; END IF;
 IF EXISTS(SELECT FROM field_review v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.old_publisher OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition)
 THEN RAISE EXCEPTION 'Field target precondition failed'; END IF;
END $$;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM author_review v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
INSERT INTO book_author(book_id,author_id,position) SELECT book_id,author_id,position FROM expected_credits;
UPDATE book_record b SET publisher=v.new_publisher,publication_year=v.new_year,edition_label=v.new_edition FROM field_review v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS
 (SELECT FROM before_books s FULL JOIN book_record b USING(book_id)
 WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label')
 OR (NOT EXISTS (SELECT FROM field_review v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b)))
 THEN RAISE EXCEPTION 'Unexpected change to catalogue'; END IF;
 IF EXISTS (SELECT FROM field_review v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_publisher OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition)
 THEN RAISE EXCEPTION 'Metadata not applied'; END IF;
 IF EXISTS (SELECT * FROM before_credits EXCEPT SELECT * FROM book_author) OR
    EXISTS (SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM before_credits UNION ALL SELECT book_id,author_id,position FROM expected_credits)) OR
    (SELECT count(*) FROM book_author)<>(SELECT count(*) FROM before_credits)+(SELECT count(*) FROM expected_credits)
 THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS (SELECT * FROM before_protected EXCEPT
 (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t))
 THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label FROM book WHERE book_id IN (SELECT id FROM author_review UNION SELECT id FROM field_review) ORDER BY book_id;
ROLLBACK;
