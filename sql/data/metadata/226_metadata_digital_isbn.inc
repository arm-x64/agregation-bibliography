CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,old_isbn text,isbn text NOT NULL UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(963,'Arithmétique et cryptologie','Gilles BAILLY-MAÎTRE','Ellipses','Ellipses',2021,2021,'2e édition','2e édition','9782340046191','9782340046726'),
(981,'Analyse numérique','Francis FILBET','Dunod','Dunod',2013,2013,'2e édition','2e édition',NULL,'9782100600540'),
(982,'Algèbre et calcul formel','Loïc FOISSY; Odile FLEURY; Alain NINET','Ellipses','Ellipses',2023,2023,'2e édition','2e édition',NULL,'9782340080010'),
(997,'Exercices et problèmes de cryptographie','Damien VERGNAUD','Dunod','Dunod',2018,2018,'3e édition','3e édition',NULL,'9782100787111'),
(3204,'De l''intégration aux probabilités','Olivier GARET; Aline KURTZMANN','Ellipses','Ellipses',2019,2019,'2e édition augmentée','2e édition augmentée',NULL,'9782340057005');
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1144 OR (SELECT count(*) FROM book_author)<>3531 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.isbn IS DISTINCT FROM v.old_isbn OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM book_availability WHERE book_id IN (SELECT id FROM review_target)) OR NOT EXISTS(SELECT FROM book_record WHERE book_id=486 AND isbn IS NULL AND publication_year=2012) OR NOT EXISTS(SELECT FROM book_record WHERE book_id=651 AND isbn='9782100599103') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=656 AND isbn='9782340016682') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=1006 AND isbn='2340078563') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=938 AND isbn='9782100784615') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=676 AND isbn='9782340030206') THEN RAISE EXCEPTION 'Digital or print sibling precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
\ir shared/apply_edition_isbn.inc
