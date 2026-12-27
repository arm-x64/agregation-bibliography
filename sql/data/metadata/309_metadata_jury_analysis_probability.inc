CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(554,'Probabilités : exercices corrigés','Hervé CARRIEU',NULL,'EDP Sciences',NULL,'9782759800063'),
(561,'Realty Rules : Picturing the world in mathematics I','John L. CASTI',NULL,'Wiley Interscience',1992,NULL),
(562,'Realty Rules : Picturing the world in mathematics II','John L. CASTI',NULL,'Wiley Interscience',1992,NULL),
(564,'Probabilités et statistiques pour l’épreuve de modélisation à l’agrégation de mathématiques','Marie-Line CHABANOL; Jean-Jacques RUCH',NULL,'Ellipses',2016,'9782340013063'),
(567,'Exercices de mathématiques pour l’agrégation','Antoine CHAMBERT-LOIR; Stéfane FERMIGIER','Analyse 2','Masson',1995,'9782225848858'),
(568,'Exercices de mathématiques pour l’agrégation','Antoine CHAMBERT-LOIR; Stéfane FERMIGIER','Analyse 3','Masson',1996,'9782225853852'),
(572,'Leçons de mathématiques d’aujourd’hui','Éric CHARPENTIER; Laurent HABSIEGER; Nicolas NIKOLSKI','Vol 2','Cassini',2003,'9782842250584'),
(573,'Leçons de mathématiques d’aujourd’hui','Éric CHARPENTIER; Nicolas NIKOLSKI','Vol 3','Cassini',2007,'9782842250829'),
(574,'Leçons de mathématiques d’aujourd’hui','Éric CHARPENTIER; Frédéric BAYART','Vol 4','Cassini',NULL,'9782842251147'),
(585,'Discrete stochastic processes and applications','Jean-François COLLET',NULL,'Springer',2018,'9783319740171');
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3859 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
\ir shared/apply_year_isbn.inc
