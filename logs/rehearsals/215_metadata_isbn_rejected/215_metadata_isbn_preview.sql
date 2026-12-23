BEGIN;
CREATE TEMP TABLE isbn_review (id bigint PRIMARY KEY, old_isbn text, new_isbn text NOT NULL, expected_title text NOT NULL) ON COMMIT DROP;
INSERT INTO isbn_review VALUES
(662,NULL,'9782842250317','Exercices de mathématiques Oraux X-ens Analyse 1'),
(663,NULL,'9782842250331','Exercices de mathématiques Oraux X-ens Analyse 2'),
(676,NULL,'9782340030206','De l’intégration aux probabilités'),
(735,NULL,'9782842251611','Séries de Fourier et ondelettes'),
(882,NULL,'9782868834256','Analyse matricielle — Cours et exercices résolus'),
(933,NULL,'9782340057241','Théorie des groupes'),
(938,NULL,'9782100784615','Exercices et problèmes de cryptographie'),
(3019,NULL,'9782842251352','Exercices de mathématiques oraux X-ENS, analyse 1');
CREATE TEMP TABLE snapshot_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE snapshot_protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t;
DO $$
BEGIN
 IF NOT EXISTS (SELECT FROM book_record WHERE book_id=791 AND isbn='9782225686405') OR
    NOT EXISTS (SELECT FROM book_record WHERE book_id=1013 AND isbn='9782364936737') OR
    (SELECT count(*) FROM book_record) <> 2310 OR
    (SELECT count(*) FROM import_row) <> 3082 OR
    (SELECT count(*) FROM book_source) <> 3211 OR
    (SELECT count(*) FROM book_availability) <> 564 THEN
   RAISE EXCEPTION 'Unexpected reviewed catalogue checkpoint';
 END IF;
 IF EXISTS (SELECT FROM isbn_review v LEFT JOIN book_record b ON b.book_id=v.id
 WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.expected_title OR b.isbn IS DISTINCT FROM v.old_isbn)
 THEN RAISE EXCEPTION 'ISBN review precondition failed'; END IF;
 IF EXISTS (SELECT FROM isbn_review v JOIN book_record b ON b.book_id<>v.id
 WHERE left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=
       CASE WHEN length(v.new_isbn)=10 THEN left(v.new_isbn,9) ELSE substring(v.new_isbn FROM 4 FOR 9) END AND length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10
 OR b.book_id<>v.id AND length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND
       left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=CASE WHEN length(v.new_isbn)=10 THEN '978'||left(v.new_isbn,9) ELSE left(v.new_isbn,12) END)
 THEN RAISE EXCEPTION 'New ISBN has an equivalent candidate on another fiche; do not merge'; END IF;
END $$;
UPDATE book_record b SET isbn=v.new_isbn FROM isbn_review v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS
 (SELECT FROM snapshot_books s FULL JOIN book_record b USING(book_id)
 WHERE (to_jsonb(s)-'isbn') IS DISTINCT FROM (to_jsonb(b)-'isbn')
 OR (NOT EXISTS (SELECT FROM isbn_review v WHERE v.id=s.book_id) AND s.isbn IS DISTINCT FROM b.isbn))
 THEN RAISE EXCEPTION 'Unexpected catalogue change'; END IF;
 IF EXISTS (SELECT FROM isbn_review v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.new_isbn)
 THEN RAISE EXCEPTION 'ISBN change did not apply'; END IF;
 IF EXISTS (
 SELECT * FROM snapshot_protected EXCEPT
 (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 UNION ALL SELECT 'credits',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_author t)
 ) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT b.book_id,b.title,v.old_isbn,b.isbn FROM book_record b JOIN isbn_review v ON b.book_id=v.id ORDER BY b.book_id;
ROLLBACK;
