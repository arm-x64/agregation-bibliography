CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,old_edition text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(87,'Topologie et analyse fonctionnelle','Stéphane GONNORD; Nicolas TOSEL',NULL,NULL,'Ellipses',1996,NULL),
(668,'Algèbre et géométrie : Recueil d’exercices corrigés','Jean FRESNEL; Michel MATIGNON',NULL,NULL,'Hermann',2011,NULL),
(689,'Thèmes d’Analyse pour l’agrégation','Stéphane GONNORD; Nicolas TOSEL',NULL,NULL,'Ellipses',1996,NULL),
(1230,'Thèmes d''analyse : Topologie et analyse fonctionnelle','Stéphane GONNORD; Nicolas TOSEL',NULL,NULL,'Ellipses',1996,NULL),
(1267,'Mathématiques L1 : cours complet avec 1000 tests et exercices corrigés','Jean-Pierre MARCO; Laurent LAZZARINI; Hassan BOUALEM; Robert BROUZET; Bernhard ELSNER; Laurent KACZMAREK; Denis PENNEQUIN',NULL,NULL,'Pearson Éducation',2007,NULL),
(1268,'Mathématiques L2 : cours complet avec 700 tests et exercices corrigés','Jean-Pierre MARCO; Philippe THIEULLEN; Jacques-Arthur WEIL; Joël BENOIST; Hassan BOUALEM; Robert BROUZET; Alexandre CABOT; Marie-Line CHABANOL; Jacques FÉJOZ; Laurent LAZZARINI; Roger MANSUY; Laurent MESNAGER; Sihem MESNAGER; Denis PENNEQUIN; Alain YGER; Mohamed ZARRABI',NULL,NULL,'Pearson Éducation',2007,NULL),
(1975,'Topologie et analyse fonctionnelle : thèmes d’analyse pour l’agrégation','Stéphane GONNORD; Nicolas TOSEL',NULL,NULL,'Ellipses',1996,NULL),
(2619,'Valeurs propres de matrices','Françoise CHATELIN',NULL,NULL,'Masson',1988,NULL),
(2656,'Mathématiques, cours et exercices corrigés : 2ème année MP, PC, PSI','Claude DESCHAMPS; André WARUSFEL; François MOULIN; Jean-François RUAUD; Anne MIQUEL; Jean-Claude SIFRE',NULL,NULL,'Dunod',2001,NULL),
(2712,'Thèmes d''Analyse pour l''agrégation : Topologie et Analyse fonctionnelle','Stéphane GONNORD; Nicolas TOSEL',NULL,NULL,'Ellipses',1996,NULL);
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=689 AND volume='Topologie et Analyse fonctionnelle') THEN RAISE EXCEPTION 'Volume precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
\ir shared/apply_year_isbn.inc
