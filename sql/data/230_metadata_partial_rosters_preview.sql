BEGIN;
CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,old_credit text) ON COMMIT DROP;
INSERT INTO roster_target VALUES
(373,'Algèbre 3','François ARNAULT; Gilles BAILLY-MAÎTRE; Yves BENJAMIN et al.'),
(631,'Les Nombres','Heinz-Dieter EBBINGHAUS et al.'),
(796,'Analyse L3','Jean-Pierre MARCO et al.'),
(954,'Mathématiques appliquées L3','Alain YGER et al.'),
(1538,'Mathématiques L3 : Algèbre','François ARNAULT et al.'),
(1565,'Compilateurs','Dick GRUNE et al.');
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(373,1,'François','ARNAULT'),(373,2,'Gilles','BAILLY-MAÎTRE'),(373,3,'Yves','BENJAMIN'),(373,4,'Philippe','DU BOIS'),(373,5,'Lionel','DUCOS'),(373,6,'Aurélien','GALATEAU'),(373,7,'Henri','LOMBARDI'),(373,8,'Cécile','POIRIER'),(373,9,'Claude','QUITTÉ'),(373,10,'Maxime','REBOUT'),(373,11,'Matthieu','ROMAGNY'),(373,12,'Julien','ROQUES'),
(631,1,'Heinz-Dieter','EBBINGHAUS'),(631,2,'Hans','HERMES'),(631,3,'Friedrich','HIRZEBRUCH'),(631,4,'Max','KOECHER'),(631,5,'Klaus','LAMOTKE'),(631,6,'Klaus','MAINZER'),(631,7,'Jürgen','NEUKIRCH'),(631,8,'Alexander','PRESTEL'),(631,9,'Reinhold','REMMERT'),
(796,1,'Jean-Pierre','MARCO'),(796,2,'Hakim','BOUMAZA'),(796,3,'Benjamin','COLLAS'),(796,4,'Stéphane','COLLION'),(796,5,'Marie','DELLINGER'),(796,6,'Zoé','FAGET'),(796,7,'Laurent','LAZZARINI'),(796,8,'Florent','SCHAFFHAUSER'),
(954,1,'Rémi','ABGRALL'),(954,2,'Sophie','ABGRALL'),(954,3,'Didier','AUSSEL'),(954,4,'Jean-Pierre','DEDIEU'),(954,5,'Robert','DEVILLE'),(954,6,'Charles','DOSSAL'),(954,7,'Jean-Charles','FAUGÈRE'),(954,8,'Patrick','FISHER'),(954,9,'Philippe','GABORIT'),(954,10,'Khodor','KHADRA'),(954,11,'Alain-Yves','LE ROUX'),(954,12,'Pierre','MARÉCHAL'),(954,13,'Pierre','PESNEAU'),(954,14,'Mohab','SAFEY EL DIN'),(954,15,'Philippe','THIEULLEN'),(954,16,'Jacques-Arthur','WEIL'),(954,17,'Alain','YGER'),
(1565,1,'Dick','GRUNE'),(1565,2,'Henri E.','BAL'),(1565,3,'Ceriel J. H.','JACOBS'),(1565,4,'Koen G.','LANGENDOEN');
INSERT INTO roster_credit SELECT 1538,position,first_name,last_name FROM roster_credit WHERE id=373;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1144 OR (SELECT count(*) FROM book_author)<>3531 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book b ON b.book_id=v.id LEFT JOIN book_record r ON r.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.old_credit OR NOT r.additional_authors OR r.unresolved_authors IS NOT NULL) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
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
UPDATE book_record SET additional_authors=false WHERE book_id IN (SELECT id FROM roster_target);
DO $$
BEGIN
 IF EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'additional_authors') OR b.additional_authors IS DISTINCT FROM (s.additional_authors AND NOT EXISTS(SELECT FROM roster_target v WHERE v.id=s.book_id))) THEN RAISE EXCEPTION 'Unexpected record change'; END IF;
 IF EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected authority change'; END IF;
 IF EXISTS(SELECT book_id,author_id FROM old_credits EXCEPT SELECT book_id,author_id FROM book_author) OR EXISTS(SELECT * FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits WHERE book_id NOT IN (SELECT id FROM roster_target) UNION ALL SELECT * FROM expected_credits)) OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT count(*) AS inserted_author_count FROM inserted_authors;
SELECT count(*)-(SELECT count(*) FROM old_credits) AS added_links FROM book_author;
SELECT book_id,title,authors,isbn FROM book WHERE book_id IN (SELECT id FROM roster_target) ORDER BY book_id;
ROLLBACK;
