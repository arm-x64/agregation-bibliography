BEGIN;
CREATE TEMP TABLE author_review(id bigint, position int, first_name text, last_name text, expected_title text, PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO author_review VALUES
(1648,1,'Yves','LADEGAILLERIE','Géométrie pour le CAPES de mathématiques'),
(1651,1,'Jean','DE BIASI','Mathématiques pour le CAPES et l''agrégation interne'),
(1662,1,'Jean-Marie','MONIER','Algèbre MPSI : cours méthodes et exercices corrigés'),
(1677,1,'Guy','AULIAC','Exercices corrigés d''analyse pour le CAPES et l''agrégation interne'),
(1677,2,'Jean-Yves','CABY','Exercices corrigés d''analyse pour le CAPES et l''agrégation interne'),
(1685,1,'Jamal','KARMATI','51 leçons pour la première épreuve orale d''exposé : agrégation interne/CAERPA mathématiques'),
(1685,2,'Sévan','POLTEAU','51 leçons pour la première épreuve orale d''exposé : agrégation interne/CAERPA mathématiques'),
(1686,1,'Jean-Étienne','ROMBALDI','Mathématiques pour l''agrégation : algèbre et géométrie'),
(1689,1,'Jean-Marie','MONIER','Analyse MPSI : cours méthodes et exercices corrigés'),
(1692,1,'Jean-François','DANTZER','Mathématiques pour l''agrégation interne : analyse et probabilités : cours et exercices corrigés'),
(1693,1,'Jean-Étienne','ROMBALDI','Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques'),
(1696,1,'Jérôme','ESCOFFIER','Probabilités et statistiques pour le CAPES et l''agrégation interne'),
(1701,1,'Jean-Étienne','ROMBALDI','Éléments d''analyse réelle'),
(1706,1,'Jean-Marc','GARNIER','Les mathématiques du CAPES : écrit et oral'),
(1707,1,'Maximilien','DREVETON','Leçons pour l''agrégation de mathématiques : préparation à l''oral'),
(1708,1,'Jean-Claude','JACQUENS','L''oral en poche : agrégation interne de mathématiques'),
(1708,2,'Jean','FRANCHINI','L''oral en poche : agrégation interne de mathématiques'),
(1709,1,'Julien','ROUYER','Réviser les bases pour l''agrégation de mathématiques'),
(1710,1,'Jean-Étienne','ROMBALDI','Thèmes pour l''agrégation de mathématiques'),
(1711,1,'Jean','FRANCHINI','Cours particuliers de mathématiques pour l''agrégation interne'),
(1711,2,'Jean-Claude','JACQUENS','Cours particuliers de mathématiques pour l''agrégation interne'),
(1715,1,'Jean-Étienne','ROMBALDI','Mathématiques pour l''agrégation : algèbre et géométrie'),
(1720,1,'Michèle','AUDIN','Géométrie L3-M1');
CREATE TEMP TABLE field_review(id bigint PRIMARY KEY, title text, isbn text, old_publisher text, new_publisher text, old_year int, new_year int, old_edition text, new_edition text) ON COMMIT DROP;
INSERT INTO field_review VALUES
(1648,'Géométrie pour le CAPES de mathématiques',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1651,'Mathématiques pour le CAPES et l''agrégation interne',NULL,NULL,'Ellipses',NULL,NULL,NULL,'3e édition'),
(1662,'Algèbre MPSI : cours méthodes et exercices corrigés',NULL,NULL,'Dunod',NULL,NULL,NULL,'4e édition'),
(1677,'Exercices corrigés d''analyse pour le CAPES et l''agrégation interne',NULL,NULL,'Ellipses',NULL,2005,NULL,NULL),
(1685,'51 leçons pour la première épreuve orale d''exposé : agrégation interne/CAERPA mathématiques',NULL,NULL,'Dunod',NULL,2020,NULL,NULL),
(1686,'Mathématiques pour l''agrégation : algèbre et géométrie',NULL,NULL,'De Boeck Supérieur',NULL,2021,NULL,'2e édition'),
(1689,'Analyse MPSI : cours méthodes et exercices corrigés',NULL,NULL,'Dunod',NULL,NULL,NULL,NULL),
(1692,'Mathématiques pour l''agrégation interne : analyse et probabilités : cours et exercices corrigés',NULL,NULL,'Vuibert',NULL,NULL,NULL,NULL),
(1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques',NULL,NULL,'EDP Sciences',NULL,2004,NULL,NULL),
(1696,'Probabilités et statistiques pour le CAPES et l''agrégation interne',NULL,NULL,'Ellipses',NULL,NULL,NULL,'3e édition'),
(1701,'Éléments d''analyse réelle',NULL,NULL,'EDP Sciences',NULL,NULL,NULL,'2e édition'),
(1706,'Les mathématiques du CAPES : écrit et oral',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1707,'Leçons pour l''agrégation de mathématiques : préparation à l''oral',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1708,'L''oral en poche : agrégation interne de mathématiques',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1709,'Réviser les bases pour l''agrégation de mathématiques',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1710,'Thèmes pour l''agrégation de mathématiques',NULL,NULL,'EDP Sciences',NULL,NULL,NULL,'2e édition'),
(1711,'Cours particuliers de mathématiques pour l''agrégation interne',NULL,NULL,'Ellipses',NULL,NULL,NULL,NULL),
(1715,'Mathématiques pour l''agrégation : algèbre et géométrie',NULL,NULL,'De Boeck Supérieur',NULL,2021,NULL,'2e édition'),
(1720,'Géométrie L3-M1',NULL,NULL,'EDP Sciences',NULL,NULL,NULL,NULL);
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
    NOT EXISTS (SELECT FROM book_author WHERE book_id=1087)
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
