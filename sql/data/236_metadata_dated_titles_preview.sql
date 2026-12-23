BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,new_year int,edition text,isbn text,volume text) ON COMMIT DROP;
INSERT INTO targets VALUES
(535,'Annales des Olympiades internationales de mathématiques 1976-2005','Paul BOURGADE','Cassini','Cassini',2005,NULL,'9782842250874',NULL),
(609,'Dunod Mathématiques, cours et exercices corrigés','Claude DESCHAMPS; André WARUSFEL et al.',NULL,'Dunod',NULL,NULL,NULL,'1ère année MPSI, PCSI, PTSI'),
(610,'Dunod Mathématiques, cours et exercices corrigés','Claude DESCHAMPS; André WARUSFEL et al.',NULL,'Dunod',NULL,NULL,NULL,'2ème année MP, PC, PSI'),
(1656,'Annales de l''agrégation interne de mathématiques 2008 à 2010 : 6 problèmes corrigés','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',NULL,'Publibook',2010,NULL,'9782748355086',NULL),
(2284,'Annales du CAPES externe de mathématiques 2009 à 2011 + 2 problèmes corrigés','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',NULL,'Publibook',2011,NULL,NULL,NULL),
(2380,'Annales de l''agrégation interne 2005 à 2013','Dany-Jack MERCIER',NULL,'Publibook',2013,NULL,NULL,NULL),
(2612,'Cours de calcul différentiel (1977)','Henri CARTAN','Hermann','Hermann',1977,'Nouvelle édition refondue et corrigée',NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1167 OR (SELECT count(*) FROM book_author)<>3635 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS NOT NULL OR b.isbn IS NOT NULL OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE v.isbn IS NOT NULL AND b.source_filename LIKE '%rapport_2026-online.csv') THEN RAISE EXCEPTION 'Digital source must be investigated before print ISBN assignment'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM targets v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
CREATE TEMP TABLE new_credit ON COMMIT DROP AS SELECT 2380::bigint AS book_id,author_id,2 AS position FROM authors WHERE first_name='Jean-Étienne' AND last_name='ROMBALDI' AND suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credit)<>1 OR (SELECT count(*) FROM old_credits WHERE book_id=2380)<>1 OR EXISTS(SELECT FROM old_credits o JOIN new_credit n USING(book_id) WHERE o.author_id=n.author_id OR o.position=n.position) THEN RAISE EXCEPTION 'Credit identity mismatch'; END IF;
END $$;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credit;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.edition,isbn=v.isbn FROM targets v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label'-'isbn') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label'-'isbn') OR (NOT EXISTS(SELECT FROM targets v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.edition OR b.isbn IS DISTINCT FROM v.isbn) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credit)) OR EXISTS(SELECT * FROM new_credit EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,volume FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
