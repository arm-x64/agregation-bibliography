BEGIN;
CREATE TEMP TABLE targets(id bigint PRIMARY KEY,title text,volume text,credit text,partial boolean) ON COMMIT DROP;
INSERT INTO targets VALUES
(572,'Leçons de mathématiques d’aujourd’hui','Vol 2','Éric CHARPENTIER; Nicolas NIKOLSKI',false),
(574,'Leçons de mathématiques d’aujourd’hui','Vol 4','Éric CHARPENTIER; Nicolas NIKOLSKI',false),
(2614,'Leçons de mathématiques d''aujourd''hui',NULL,'Pierre CARTIER; Jean-Pierre KAHANE; Vladimir ARNOLD et al.',true);
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster VALUES
(572,1,'Éric','CHARPENTIER'),(572,2,'Laurent','HABSIEGER'),(572,3,'Nicolas','NIKOLSKI'),
(574,1,'Éric','CHARPENTIER'),(574,2,'Frédéric','BAYART'),
(2614,1,'Pierre','CARTIER'),(2614,2,'Jean-Pierre','KAHANE'),(2614,3,'Vladimir','ARNOLD'),
(2614,4,'Don','ZAGIER'),(2614,5,'Haïm','BRÉZIS'),(2614,6,'Bernard','MALGRANGE'),(2614,7,'John','COATES'),(2614,8,'Yves','MEYER'),(2614,9,'Henry','HELSON'),(2614,10,'Yves','COLIN DE VERDIÈRE'),(2614,11,'Frédéric','PHAM'),(2614,12,'Pierre-Louis','LIONS');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1169 OR (SELECT count(*) FROM book_author)<>3660 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM targets v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.volume IS DISTINCT FROM v.volume OR b.publisher IS DISTINCT FROM 'Cassini' OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL OR r.additional_authors IS DISTINCT FROM v.partial OR r.unresolved_authors IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF (SELECT count(*) FROM new_author)<>8 OR EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
CREATE TEMP TABLE removed_credit ON COMMIT DROP AS SELECT o.* FROM old_credits o JOIN authors a USING(author_id) WHERE o.book_id=574 AND a.first_name='Nicolas' AND a.last_name='NIKOLSKI';
DO $$
BEGIN
 IF (SELECT count(*) FROM removed_credit)<>1 OR (SELECT count(*) FROM expected_credits)<>17 OR EXISTS(SELECT book_id,author_id FROM old_credits WHERE book_id IN (SELECT id FROM targets) EXCEPT (SELECT book_id,author_id FROM expected_credits UNION ALL SELECT book_id,author_id FROM removed_credit)) THEN RAISE EXCEPTION 'Unexpected roster change'; END IF;
END $$;
-- Only the erroneous series-wide director link on volume 4 is replaced.
DELETE FROM book_author a USING removed_credit r WHERE a.book_id=r.book_id AND a.author_id=r.author_id;
UPDATE book_author SET position=position+1000 WHERE book_id IN (SELECT id FROM targets);
UPDATE book_author a SET position=v.position FROM expected_credits v WHERE a.book_id=v.book_id AND a.author_id=v.author_id;
INSERT INTO book_author(book_id,author_id,position) SELECT v.book_id,v.author_id,v.position FROM expected_credits v WHERE NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=v.book_id AND o.author_id=v.author_id);
UPDATE book_record SET additional_authors=false,volume='Vol 1' WHERE book_id=2614;
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'additional_authors'-'volume') IS DISTINCT FROM (to_jsonb(b)-'additional_authors'-'volume') OR (s.book_id<>2614 AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF NOT EXISTS(SELECT FROM book_record WHERE book_id=2614 AND volume='Vol 1' AND NOT additional_authors AND isbn IS NULL AND publication_year IS NULL AND edition_label IS NULL) THEN RAISE EXCEPTION 'Metadata update failed'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT * FROM old_credits WHERE book_id NOT IN (SELECT id FROM targets) EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits WHERE book_id NOT IN (SELECT id FROM targets) UNION ALL SELECT * FROM expected_credits)) OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS net_added_links FROM book_author;
SELECT book_id,title,authors,volume,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM targets) ORDER BY book_id;
ROLLBACK;
