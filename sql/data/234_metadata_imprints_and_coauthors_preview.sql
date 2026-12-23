BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,credit text,publisher text,pub_year int,coauthor_first text,coauthor_last text) ON COMMIT DROP;
INSERT INTO targets VALUES
(9,'Élimination : le cas d''une variable','François APÉRY','Hermann',2006,'Jean-Pierre','JOUANOLOU'),
(20,'Analyse complexe et équations différentielles','Luís BARREIRA','EDP Sciences',2011,NULL,NULL),
(23,'Modélisation stochastique et simulation','Bernard BERCU','Dunod',2007,'Djalil','CHAFAÏ'),
(26,'Algebraic graph theory','Norman L. BIGGS','Cambridge University Press',NULL,NULL,NULL),
(28,'Percolation','Béla BOLLOBÁS','Cambridge University Press',2006,'Oliver','RIORDAN');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1160 OR (SELECT count(*) FROM book_author)<>3626 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.isbn IS NOT NULL OR b.edition_label IS NOT NULL OR r.additional_authors OR r.unresolved_authors IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM targets v WHERE v.coauthor_last IS NOT NULL AND ((SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1 OR (SELECT count(*) FROM authors a WHERE a.first_name=v.coauthor_first AND a.last_name=v.coauthor_last AND a.suffix IS NULL)>1)) THEN RAISE EXCEPTION 'Credit precondition failed'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT coauthor_first AS first_name,coauthor_last AS last_name FROM targets v WHERE coauthor_last IS NOT NULL AND NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.coauthor_first AND a.last_name=v.coauthor_last AND a.suffix IS NULL);
DO $$
BEGIN
 IF EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,2 AS position FROM targets v JOIN authors a ON a.first_name=v.coauthor_first AND a.last_name=v.coauthor_last AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>3 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected new credit'; END IF;
END $$;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
UPDATE book_record b SET publisher=v.publisher,publication_year=v.pub_year FROM targets v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year') OR (NOT EXISTS(SELECT FROM targets v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT FROM targets v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.publisher OR b.publication_year IS DISTINCT FROM v.pub_year) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
