CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_pub text,new_pub text,old_year int,new_year int,old_edition text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2032,'Introduction à Scilab','Jean-Philippe CHANCELIER; François DELEBECQUE; Claude GOMEZ; Maurice GOURSAT; Ramine NIKOUKHAH; Serge STEER','Springer','Springer',2001,2001,NULL,NULL,'9782287597312'),
(3007,'Analyse fonctionnelle : Théorie et applications','Haïm BRÉZIS','Dunod','Dunod',2005,2005,NULL,'Nouvelle présentation','9782100493364'),
(3025,'Analyse mathématique III','Roger GODEMENT','Springer','Springer',2001,2001,NULL,'1re édition','9783540661429'),
(3035,'Mesures, intégration, convolution et transformée de Fourier des fonctions','El Haj LAAMRI','Dunod','Dunod',2007,2007,NULL,NULL,'9782100510429'),
(3040,'Mathématiques Analyse L3 : Cours complet avec 600 tests et exercices corrigés','Jean-Pierre MARCO; Hakim BOUMAZA; Benjamin COLLAS; Stéphane COLLION; Marie DELLINGER; Zoé FAGET; Laurent LAZZARINI; Florent SCHAFFHAUSER','Pearson Education','Pearson Education',2009,2009,NULL,'1re édition (2009)',NULL),
(3045,'Probabilités 1 : Licence CAPES','Jean-Yves OUVRARD','Cassini','Cassini',2007,2007,NULL,'2e édition',NULL),
(3046,'Probabilités 2 : Master Agrégation','Jean-Yves OUVRARD','Cassini','Cassini',2009,2009,NULL,'3e édition',NULL),
(3062,'Dérivation, intégration','Claude WAGSCHAL','Hermann','Hermann',2012,2012,NULL,'Nouvelle édition revue et augmentée',NULL),
(3090,'Galois Theory','David A. COX','Wiley','Wiley',2004,2004,NULL,'1re édition',NULL);
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3739 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.isbn IS NOT NULL OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE b.source_filename ~* 'rapport_2026-online|numerique|digital|ebook') THEN RAISE EXCEPTION 'Digital source must be investigated before print ISBN assignment'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
\ir shared/apply_edition_isbn.inc
