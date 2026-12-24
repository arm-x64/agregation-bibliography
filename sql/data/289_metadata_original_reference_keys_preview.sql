BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,old_title text,credit text,old_pub text,new_title text,new_pub text,new_year int,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2172,'A First Course in Linear Algebra','Rob BEEZER',NULL,'A First Course in Linear Algebra',NULL,NULL,'Livre libre en ligne'),
(2176,'Calcul formel, mode d’emploi','Philippe DUMAS; Claude GOMEZ; Bruno SALVY; Paul ZIMMERMANN',NULL,'Calcul formel : mode d’emploi. Exemples en Maple',NULL,NULL,'Réédition électronique par les auteurs'),
(2177,'Ideals, Varieties, and Algorithms','David A. COX; John LITTLE; Donal O’SHEA',NULL,'Ideals, Varieties, and Algorithms','Springer',NULL,NULL),
(2179,'Calcul formel avec MuPAD','François MALTEY',NULL,'Calcul formel avec MuPAD','Springer',NULL,NULL),
(2182,'Linear Programming','Vašek CHVÁTAL',NULL,'Linear Programming','W. H. Freeman',NULL,NULL),
(2192,'Theory of Linear and Integer Programming','Alexander SCHRIJVER',NULL,'Theory of Linear and Integer Programming','Wiley',NULL,NULL),
(2196,'Les contre-exemples','Bertrand HAUCHECORNE',NULL,'Les contre-exemples en mathématiques','Ellipses',2007,'2e édition revue et augmentée'),
(2198,'Oraux X-ENS [FGN03]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Analyse 1','Cassini',2003,NULL),
(2199,'Oraux X-ENS [FGN13b]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Analyse 2','Cassini',2013,NULL),
(2200,'Oraux X-ENS [FGN14]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Analyse 3','Cassini',2014,NULL),
(2201,'Oraux X-ENS [FGN12]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Analyse 4','Cassini',2012,NULL),
(2202,'Oraux X-ENS [FGN18]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Algèbre 1','Cassini',2018,NULL),
(2203,'Oraux X-ENS [FGN09]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Algèbre 2','Cassini',2009,NULL),
(2204,'Oraux X-ENS [FGN13a]','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS','Cassini','Oraux X-ENS : Algèbre 3','Cassini',2013,NULL),
(2205,'Petit Guide du Calcul Diff','François ROUVIÈRE',NULL,'Petit guide de calcul différentiel','Cassini',2009,'3e édition'),
(2207,'Équations différentielles','Sylvie BENZONI-GAVAGE',NULL,'Calcul différentiel et équations différentielles','Dunod',2010,NULL),
(2208,'Distributions','Ahmed LESFARI',NULL,'Distributions, analyse de Fourier et transformation de Laplace','Ellipses',2012,NULL),
(2209,'Séries de Fourier et transformée de Fourier','Mohammed EL AMRANI',NULL,'Analyse de Fourier dans les espaces fonctionnels - Niveau M1','Ellipses',2008,NULL),
(2210,'Fonctions usuelles et spéciales','Paul JOLISSAINT',NULL,'Fonctions d’une variable complexe - Théorie de Cauchy élémentaire et applications','Ellipses',2016,NULL),
(2211,'Analyse numérique','Alfio QUARTERONI',NULL,'Méthodes numériques : algorithmes, analyse et applications','Springer',2007,'1re édition'),
(2212,'Théorie algébrique des nombres','Ian STEWART; David TALL',NULL,'Algebraic Number Theory','Chapman & Hall',2015,NULL),
(2213,'Sémantique','Hanne Riis NIELSON; Flemming NIELSON',NULL,'Semantics with Applications: An Appetizer','Springer',2007,'1re édition'),
(2214,'Logique du premier ordre','René DAVID; Karim NOUR; Christophe RAFFALLI',NULL,'Introduction à la logique : théorie de la démonstration','Dunod',2004,NULL),
(2215,'Analyse lexicale et syntaxique','Romain LEGENDRE; François SCHWARZENTRUBER',NULL,'Compilation : analyse lexicale et syntaxique : du texte à sa structure en informatique','Ellipses',2015,NULL),
(2216,'NP-complétude','Michael R. GAREY; David S. JOHNSON',NULL,'Computers and Intractability: A Guide to the Theory of NP-Completeness','W. H. Freeman',1979,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3849 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.old_title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
CREATE TEMP TABLE new_credits ON COMMIT DROP AS
SELECT 2211::bigint AS book_id,author_id,CASE last_name WHEN 'SACCO' THEN 2 ELSE 3 END AS position FROM authors WHERE (first_name,last_name) IN (('Riccardo','SACCO'),('Fausto','SALERI')) AND suffix IS NULL;
DO $$
BEGIN
 IF (SELECT count(*) FROM new_credits)<>2 OR (SELECT count(DISTINCT position) FROM new_credits)<>2 OR EXISTS(SELECT FROM new_credits n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Credit identity/position mismatch'; END IF;
END $$;
UPDATE book_record b SET title=v.new_title,publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credits;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'title'-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'title'-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.title IS DISTINCT FROM v.new_title OR b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3851 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credits)) OR EXISTS(SELECT * FROM new_credits EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
