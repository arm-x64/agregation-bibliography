BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_edition text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1654,'Exercices pour le CAPES mathématiques (externe et interne) et l''agrégation interne. Volume 2 : Algèbre arithmétique géométrie et probabilités','Dany-Jack MERCIER',NULL,'Publibook',NULL,NULL),
(1661,'Methodix algèbre : 250 méthodes 250 exercices corrigés','Xavier MERLIN',NULL,'Ellipses',NULL,NULL),
(1671,'Algèbre probabilités','Xavier GOURDON',NULL,'Ellipses',NULL,NULL),
(1673,'Methodix analyse : 300 méthodes 250 exercices corrigés','Xavier MERLIN',NULL,'Ellipses',NULL,NULL),
(1679,'Éléments de distributions et d''équations aux dérivées partielles : cours et problèmes résolus','Claude ZUILY',NULL,'Dunod',NULL,NULL),
(1680,'Probabilités et statistiques pour le CAPES externe et l''agrégation interne de mathématiques','Jérôme ESCOFFIER',NULL,'Ellipses',NULL,NULL),
(1700,'Mathématiques tout-en-un pour la licence 2',NULL,NULL,'Dunod',NULL,NULL),
(1719,'Mathématiques pour l''agrégation : analyse et probabilités : éléments de cours avec plus de 200 exercices corrigés','Jean-François DANTZER',NULL,'Vuibert',NULL,NULL),
(1730,'L’Oral à l’agrégation de mathématiques','Lucas ISENMANN; Timothée PECATTE',NULL,'Ellipses',NULL,NULL),
(1773,'Leçons d’analyse, probabilités, algèbre et géométrie','Ivan NOURDIN',NULL,'Dunod',2001,NULL),
(1775,'Analytic Combinatorics','Philippe FLAJOLET; Robert SEDGEWICK',NULL,'Cambridge University Press',NULL,NULL),
(1782,'Fundamentals of matrix computations','David S. WATKINS',NULL,'Wiley',NULL,NULL),
(1783,'Les groupes finis et leurs représentations','Gérard RAUCH',NULL,'Ellipses',NULL,NULL),
(1785,'Algèbre corporelle','Antoine CHAMBERT-LOIR',NULL,'Éditions de l''École polytechnique',NULL,NULL),
(1797,'Éléments de géométrie et actions de groupes','Rached MNEIMNÉ',NULL,'Cassini',NULL,NULL),
(1805,'Chaos and fractals : new frontiers of science','Heinz-Otto PEITGEN',NULL,'Springer',NULL,NULL),
(1808,'Introduction à MATLAB','Jean-Thierry LAPRESTÉ',NULL,'Ellipses',NULL,NULL),
(1809,'Algèbre avec applications à l’algorithmique et à la cryptographie','Pierre MEUNIER',NULL,'Ellipses',NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1189 OR (SELECT count(*) FROM book_author)<>3810 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1301) IS DISTINCT FROM ARRAY[774,980]::bigint[] OR EXISTS (SELECT FROM book_author WHERE book_id=1700) OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1805) IS DISTINCT FROM ARRAY[723]::bigint[] THEN RAISE EXCEPTION 'Roster mismatch'; END IF;
 IF EXISTS(SELECT FROM authors WHERE last_name ~* '^(JÜRGENS|JURGENS|SAUPE)$') OR NOT EXISTS(SELECT FROM authors WHERE author_id=774 AND first_name='Jean-Pierre' AND last_name='RAMIS') OR NOT EXISTS(SELECT FROM authors WHERE author_id=980 AND first_name='André' AND last_name='WARUSFEL') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=1700 AND additional_authors=false AND unresolved_authors IS NULL) THEN RAISE EXCEPTION 'Authority or partial flag mismatch'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) VALUES ('Hartmut','JÜRGENS'),('Dietmar','SAUPE') RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credit ON COMMIT DROP AS
SELECT 1700::bigint AS book_id,author_id,position FROM old_credits WHERE book_id=1301
UNION ALL SELECT 1805,author_id,CASE WHEN last_name='JÜRGENS' THEN 2 ELSE 3 END FROM inserted_authors;
DO $$ BEGIN
 IF (SELECT count(*) FROM new_credit)<>4 OR EXISTS(SELECT FROM new_credit n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected new contributor set'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credit;
UPDATE book_record SET additional_authors=true WHERE book_id=1700;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label'-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label'-'additional_authors') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM old_books s JOIN book_record b USING(book_id) WHERE b.additional_authors IS DISTINCT FROM (s.additional_authors OR b.book_id=1700)) THEN RAISE EXCEPTION 'Unexpected partial flag change'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3814 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credit)) OR EXISTS(SELECT * FROM new_credit EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credits changed'; END IF;
 IF (SELECT count(*) FROM authors)<>1191 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t

 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
