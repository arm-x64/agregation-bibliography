BEGIN;
CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,old_credit text) ON COMMIT DROP;
INSERT INTO roster_target VALUES
(403,'Tout-en-un MP/MP* MPI/MPI*','Claude DESCHAMPS; François MOULIN et al.');
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(403,1,'Claude','DESCHAMPS'),(403,2,'François','MOULIN'),(403,3,'Emmanuel','DELSINNE'),(403,4,'François','LUSSIER'),(403,5,'Chloé','MULLAERT'),(403,6,'Serge','NICOLAS'),(403,7,'Jean','NOUGAYRÈDE'),(403,8,'Claire','TÊTE');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1162 OR (SELECT count(*) FROM book_author)<>3629 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.old_credit OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL OR NOT r.additional_authors OR r.unresolved_authors IS NOT NULL) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF (SELECT count(*) FROM book_source WHERE book_id=403)<>1 OR NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch ib USING(batch_id) WHERE s.book_id=403 AND ib.source_filename='agreg-maths.fr__livres.csv' AND i.raw_data->>'title'='Tout-en-un MP/MP* MPI/MPI*' AND i.raw_data->>'author'='Claude Deschamps, François Moulin, et al.') THEN RAISE EXCEPTION 'Source identity mismatch'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster_credit v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇ','EEEEAAAIIOOUUUC')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster_credit v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM expected_credits)<>(SELECT count(*) FROM roster_credit) THEN RAISE EXCEPTION 'Author identity resolution failed'; END IF;
 IF EXISTS(SELECT book_id,author_id FROM old_credits WHERE book_id IN (SELECT id FROM roster_target) EXCEPT SELECT book_id,author_id FROM expected_credits) THEN RAISE EXCEPTION 'Existing relationship absent from roster'; END IF;
END $$;
-- Move existing positions temporarily to avoid position uniqueness collisions.
UPDATE book_author SET position=position+1000 WHERE book_id IN (SELECT id FROM roster_target);
UPDATE book_author a SET position=v.position FROM expected_credits v WHERE a.book_id=v.book_id AND a.author_id=v.author_id;
INSERT INTO book_author(book_id,author_id,position) SELECT v.book_id,v.author_id,v.position FROM expected_credits v WHERE NOT EXISTS(SELECT FROM old_credits o WHERE o.book_id=v.book_id AND o.author_id=v.author_id);
UPDATE book_record SET additional_authors=false,publisher='Dunod',publication_year=2022,edition_label='6e édition' WHERE book_id IN (SELECT id FROM roster_target);
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'additional_authors'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'additional_authors'-'publisher'-'publication_year'-'edition_label') OR (s.book_id<>403 AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b)) OR b.additional_authors IS DISTINCT FROM (s.additional_authors AND NOT EXISTS(SELECT FROM roster_target v WHERE v.id=s.book_id))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF NOT EXISTS(SELECT FROM book_record WHERE book_id=403 AND publisher='Dunod' AND publication_year=2022 AND edition_label='6e édition' AND isbn IS NULL AND NOT additional_authors) THEN RAISE EXCEPTION 'Metadata update failed'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT book_id,author_id FROM old_credits EXCEPT SELECT book_id,author_id FROM book_author) OR EXISTS(SELECT * FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) UNION ALL SELECT * FROM expected_credits)) OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM roster_target) ORDER BY book_id;
ROLLBACK;
