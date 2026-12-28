BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,new_year int,new_edition text,new_title text,added_note text,new_isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(102,'Un bref aperçu de la géométrie différentielle','Benoît KLOECKNER',NULL,NULL,NULL,NULL,'Un bref aperçu de la géométrie projective','Original Agreg-maths reference uses différentielle; linked developments 152 and 158 concern Pascal, matching Kloeckner’s projective geometry text, including sections 3.2.5 and 4. Author-hosted manuscript and printed edition both exist; exact manifestation not established.',NULL),
(165,'Functionnal analysis','Elias M. STEIN',NULL,'Princeton University Press',NULL,NULL,'Functional Analysis',NULL,NULL),
(359,'Algorithms for Computer Algebra','Keith O. GEDDES; Stephen R. CZAPOR; George LABAHN',NULL,NULL,1992,NULL,NULL,'Original edition Kluwer Academic Publishers (1992), according to coauthor Keith Geddes. Springer archive lists the same first edition and later formats; exact imprint and medium of this citation not established.',NULL),
(367,'RMS 128-3 (2017-2018)','RMS',NULL,'Rue des Écoles',2018,NULL,NULL,'Revue de la filière mathématiques, 128, numéro 3, avril–juin 2018. Catalogue de la revue.',NULL),
(440,'Rapport 2018','Jury de l’agrégation externe de mathématiques',NULL,'Ministère de l’Éducation nationale',2018,NULL,'Rapport du jury de l’agrégation externe de mathématiques, session 2018','Rapport officiel, section mathématiques, concours externe de droit commun; publication sur devenirenseignant.gouv.fr.',NULL),
(738,'Un bref aperçu de la géométrie projective','Benoît KLOECKNER','Calvage & Mounet','Calvage & Mounet',2012,NULL,NULL,NULL,'9782916352206');
CREATE TEMP TABLE roster ON COMMIT DROP AS SELECT 165::bigint AS id,2::int AS position,a.author_id FROM authors a JOIN book_author ba USING(author_id) WHERE a.first_name='Rami' AND a.last_name='SHAKARCHI' AND a.suffix IS NULL AND ba.book_id=357;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF (SELECT count(*) FROM roster)<>1 OR EXISTS(SELECT FROM roster r JOIN old_credits o ON o.book_id=r.id AND (o.author_id=r.author_id OR o.position=r.position)) THEN RAISE EXCEPTION 'Roster authority or position mismatch'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.new_isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.new_isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.new_isbn IS NOT NULL AND (v.new_isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.new_isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,publisher=v.new_pub,isbn=v.new_isbn,edition_label=v.new_edition,title=coalesce(v.new_title,b.title),notes=CASE WHEN v.added_note IS NULL THEN b.notes ELSE concat_ws(E'\n',b.notes,v.added_note) END FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'publisher'-'isbn'-'edition_label'-'title'-'notes') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'publisher'-'isbn'-'edition_label'-'title'-'notes') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id JOIN old_books s ON s.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.publisher IS DISTINCT FROM v.new_pub OR b.isbn IS DISTINCT FROM v.new_isbn OR b.edition_label IS DISTINCT FROM v.new_edition OR b.title IS DISTINCT FROM coalesce(v.new_title,s.title) OR b.notes IS DISTINCT FROM (CASE WHEN v.added_note IS NULL THEN s.notes ELSE concat_ws(E'\n',s.notes,v.added_note) END)) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3858 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=165 AND authors='Elias M. STEIN; Rami SHAKARCHI') THEN RAISE EXCEPTION 'Unexpected roster'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
