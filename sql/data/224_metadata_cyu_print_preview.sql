BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1653,'Exercices pour le CAPES mathématiques (externe et interne) et l''agrégation interne. Volume 1 : Algèbre arithmétique et géométrie','Dany-Jack MERCIER',NULL,'Publibook',NULL,2005,NULL,NULL,'9782748309959'),
(1655,'Annales de l''agrégation interne de mathématiques 2005 à 2013 : 18 problèmes corrigés de la session 2013 avec rappels de cours','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',NULL,'Publibook',NULL,2013,NULL,NULL,'9782342009408'),
(1670,'Analyse : la bonne méthode au bon moment !','Éric SOROSINA','Ediscience','Ediscience',NULL,2003,NULL,'Nouvelle édition','9782100068104'),
(1681,'Agrégation interne : analyse résumés de cours et exercices','Georges SKANDALIS',NULL,'Calvage & Mounet',NULL,2024,NULL,'2e édition revue et augmentée','9782493230195'),
(1687,'Algèbre et géométrie : la bonne méthode au bon moment !','Éric SOROSINA',NULL,'Ediscience',NULL,2004,NULL,NULL,'9782100484454'),
(1689,'Analyse MPSI : cours méthodes et exercices corrigés','Jean-Marie MONIER','Dunod','Dunod',NULL,2006,NULL,'5e édition','9782100498376'),
(1693,'Éléments d''analyse réelle : CAPES et agrégation interne de mathématiques','Jean-Étienne ROMBALDI','EDP Sciences','EDP Sciences',2004,2004,NULL,NULL,'9782868836816');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1144 OR (SELECT count(*) FROM book_author)<>3531 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET isbn=v.isbn,publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
