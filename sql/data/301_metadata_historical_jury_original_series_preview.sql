BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(121,'Markov chains','James R. NORRIS',NULL,NULL,'Cambridge University Press',1997,NULL),
(184,'Calculabilité et décidabilité','Jean-Michel AUTEBERT',NULL,NULL,'Masson',1992,NULL),
(524,'Géométrie algorithmique','Jean-Daniel BOISSONNAT; Mariette YVINEC',NULL,NULL,'Ediscience',1995,NULL),
(610,'Dunod Mathématiques, cours et exercices corrigés','Claude DESCHAMPS; André WARUSFEL et al.',NULL,NULL,'Dunod',2001,NULL),
(632,'Géométrie analytique classique','Jean-Denis EIDEN',NULL,NULL,'Calvage & Mounet',2009,NULL),
(812,'Réduction des endomorphismes','Rached MNEIMNÉ',NULL,NULL,'Calvage & Mounet',2006,NULL),
(831,'Markov chains','James R. NORRIS',NULL,NULL,'Cambridge',1997,NULL),
(944,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(945,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(946,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(947,'Mathématiques','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(1277,'Réduction des endomorphismes','Rached MNEIMNÉ',NULL,NULL,'Calvage & Mounet',2006,NULL),
(1421,'Géométrie analytique classique','Jean-Denis EIDEN',NULL,NULL,'Calvage & Mounet',2009,NULL),
(1825,'Géométrie algorithmique','Jean-Daniel BOISSONNAT; Mariette YVINEC',NULL,NULL,'Ediscience',1995,NULL),
(1840,'Théorie des langages et des automates','Jean-Michel AUTEBERT',NULL,NULL,'Masson',1994,NULL),
(2564,'Calculabilité et décidabilité','Jean-Michel AUTEBERT',NULL,NULL,'Masson',1992,NULL),
(2565,'Théorie des langages et des automates','Jean-Michel AUTEBERT',NULL,NULL,'Masson',1994,NULL),
(2838,'Markov chains','James R. NORRIS',NULL,NULL,'Cambridge University Press',1997,NULL),
(2917,'Mathématiques : Analyse','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(2918,'Mathématiques : Arithmétique','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(2919,'Mathématiques : Géométrie','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL),
(2920,'Mathématiques : Probabilités','André WARUSFEL; Paul ATTALI; Michel COLLET; Christian GAUTIER; Serge NICOLAS',NULL,NULL,'Vuibert',2002,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM (VALUES (610,'2ème année MP, PC, PSI'),(944,'Analyse'),(945,'Arithmétique'),(946,'Géométrie'),(947,'Probabilités')) v(id,vol) LEFT JOIN book b ON b.book_id=v.id WHERE b.volume IS DISTINCT FROM v.vol) THEN RAISE EXCEPTION 'Volume precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn) THEN RAISE EXCEPTION 'Target update failed'; END IF;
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
