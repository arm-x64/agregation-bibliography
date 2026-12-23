BEGIN;
CREATE TEMP TABLE targets(id bigint,title text,credit text,first_name text,last_name text,position int,expected_publisher text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO targets VALUES
(186,'Term rewriting and All That','Franz BAADER','Tobias','NIPKOW',2,NULL),
(1241,'Introduction à la théorie des nombres','Godfrey Harold HARDY','Edward Maitland','WRIGHT',2,NULL),
(1250,'Éléments de la théorie des fonctions et de l''analyse fonctionnelle','Andreï KOLMOGOROV','Sergueï','FOMINE',2,'Mir'),
(1307,'Carrefours entre analyse, algèbre et géométrie','Marc ROGALSKI','Aline','ROBERT',2,'Ellipses'),
(1307,'Carrefours entre analyse, algèbre et géométrie','Marc ROGALSKI','Nicolas','POUYANNE',3,'Ellipses');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1167 OR (SELECT count(*) FROM book_author)<>3636 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.expected_publisher OR b.publication_year IS NOT NULL OR b.isbn IS NOT NULL OR b.edition_label IS NOT NULL OR r.additional_authors OR r.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1 OR (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT first_name,last_name FROM targets v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF (SELECT count(*) FROM new_author)<>2 OR EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM targets v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>5 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Unexpected new credit'; END IF;
END $$;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF EXISTS(SELECT * FROM old_books EXCEPT SELECT * FROM book_record) OR EXISTS(SELECT * FROM book_record EXCEPT SELECT * FROM old_books) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
