BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_year int,new_year int,new_pub text,new_edition text,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(1270,'Algèbre et géométrie pour le CAPES et l''agrégation','Pierre MAZET',1996,1996,'Ellipses',NULL,'9782729846725'),
(1698,'Maths tout-en-un MP/MP*-MPI/MPI*','Claude DESCHAMPS; François MOULIN; Yoann GENTRIC',2025,2025,'Dunod','7e édition','9782100884742'),
(1699,'Maths tout-en-un PC/PC*','Claude DESCHAMPS; François MOULIN; Yoann GENTRIC',2026,2026,'Dunod','3e édition','9782100897162'),
(1824,'Exercices d’algorithmique : oraux d’ENS','Jean-Claude BAJARD',1997,1997,'International Thomson Publishing France',NULL,'9782841801053'),
(1833,'Graphes, ordres programmation linéaire : cours et exercices','Bachir SADI',2020,2020,'Ellipses',NULL,NULL),
(1834,'Graphes et combinatoire : cours avec 210 exercices corrigés','Francette BORIES-LONGUET',2015,2015,'Ellipses',NULL,NULL),
(1835,'Introduction à la théorie des graphes : cours et exercices corrigés','Irène LARRAMENDY VALVERDE',2015,2018,'Ellipses',NULL,NULL),
(1836,'Éléments de théorie des graphes','Alain BRETTO',2012,2012,'Springer','1re édition',NULL),
(1846,'Calculateurs, calculs, calculabilité','Olivier RIDOUX; Gilles LESVENTES',2008,2008,'Dunod',NULL,'9782100515882'),
(1857,'Lambda-calcul : types et modèles','Jean-Louis KRIVINE',1990,1990,'Masson',NULL,'9782225820915'),
(1925,'Les épreuves écrites de Maths : annales corrigées et commentées de l’agrégation interne, concours 2020-2025','Adrien FONTAINE; Alexandre GÉLIN; Axel ROGUE',2025,2025,'Ellipses',NULL,NULL),
(1926,'Agrégation de mathématiques : 10 ans d’annales avec corrigés détaillés de questions fondamentales, concours externe, interne et spécial docteur','Julien ROUYER; Valentin MASSICOT',2025,2025,'Ellipses',NULL,NULL),
(1927,'Réviser les bases pour l’agrégation de mathématiques : rappels fondamentaux, exercices d’annales corrigés','Julien ROUYER',2022,2022,'Ellipses',NULL,NULL),
(1928,'Annales de l’agrégation interne de mathématiques 2005 à 2013 : 18 problèmes corrigés avec rappels de cours','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',2013,2013,'Publibook',NULL,NULL),
(1930,'Annales de l’agrégation interne de mathématiques 2008 à 2010 : 6 problèmes corrigés','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',2010,2010,'Publibook',NULL,NULL),
(1931,'Annales de l’agrégation interne de mathématiques 2005 à 2007 : 6 problèmes corrigés','Dany-Jack MERCIER; Jean-Étienne ROMBALDI',2007,2007,'Publibook',NULL,'9782748335972'),
(1932,'Modélisation mathématique : un autre regard','Alain LICHNEWSKY',2002,2002,'Springer','1re édition',NULL),
(1934,'Agrégation de mathématiques : 16 sujets de l’agrégation externe intégralement corrigés','André WARUSFEL',2001,2001,'Vuibert',NULL,'9782711789641'),
(1935,'Mathématiques : 14 problèmes corrigés posés à l’agrégation interne avec une théorie de la réduction des endomorphismes','Jean-Marie ARNAUDIÈS',1998,1998,'Vuibert',NULL,'9782711789054'),
(1936,'Problèmes d’analyse pour l’agrégation : corrigés des sujets de 1986 à 1995','Jacques VAUTHIER',1996,1996,'Masson',NULL,NULL);
CREATE TEMP TABLE roster(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position),UNIQUE(id,first_name,last_name)) ON COMMIT DROP;
INSERT INTO roster VALUES
(1698,4,'Emmanuel','DELSINNE'),(1698,5,'François','LUSSIER'),(1698,6,'Chloé','MULLAERT'),(1698,7,'Serge','NICOLAS'),(1698,8,'Jean','NOUGAYRÈDE'),(1698,9,'Claire','TÊTE'),
(1699,4,'Emmanuel','DELSINNE'),(1699,5,'François','LUSSIER'),(1699,6,'Chloé','MULLAERT'),(1699,7,'Serge','NICOLAS'),(1699,8,'Jean','NOUGAYRÈDE'),(1699,9,'Claire','TÊTE'),
(1834,2,'Jorge Luis','RAMÍREZ ALFONSÍN'),(1835,2,'Alain','MARIE-JEANNE'),(1836,2,'Alain','FAISANT'),(1836,3,'François','HENNECART'),(1936,2,'Jean-Jacques','PRAT');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3745 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS DISTINCT FROM v.old_year OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_source s ON s.book_id=v.id JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE v.isbn IS NOT NULL AND v.id NOT IN (1698,1699) AND b.source_filename ~* 'rapport_2026-online|numerique|digital|ebook|cyu.libguides') THEN RAISE EXCEPTION 'Unexpected potentially digital source'; END IF;
 IF EXISTS(SELECT FROM (VALUES(1698),(1699)) v(id) WHERE (SELECT count(*) FROM book_source s JOIN import_row i USING(import_row_id) JOIN import_batch b USING(batch_id) WHERE s.book_id=v.id AND b.source_filename='cyu.libguides.com__c.php-questionmark-g=673239-ampersand-p=5093681.csv')<>1 OR (SELECT count(*) FROM book_source s WHERE s.book_id=v.id)<>1) THEN RAISE EXCEPTION 'CYU eBook provenance changed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
 IF EXISTS(SELECT FROM roster v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
CREATE TEMP TABLE new_author ON COMMIT DROP AS SELECT DISTINCT v.first_name,v.last_name FROM roster v WHERE NOT EXISTS(SELECT FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL);
DO $$
BEGIN
 IF (SELECT count(*) FROM new_author)<>3 OR EXISTS(SELECT FROM new_author n JOIN authors a ON lower(translate(a.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI'))=lower(translate(n.last_name,'ÉÈÊËÀÂÄÎÏÔÖÙÛÜÇÍ','EEEEAAAIIOOUUUCI')) AND lower(left(a.first_name,1))=lower(left(n.first_name,1))) THEN RAISE EXCEPTION 'Possible existing author authority'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) SELECT first_name,last_name FROM new_author ORDER BY last_name,first_name RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS SELECT v.id AS book_id,a.author_id,v.position FROM roster v JOIN authors a ON a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>17 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition,isbn=v.isbn FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'isbn'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'isbn'-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.isbn IS DISTINCT FROM v.isbn OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM authors)<>1181 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3762 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
