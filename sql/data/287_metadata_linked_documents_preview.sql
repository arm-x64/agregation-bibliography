BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,old_title text,credit text,new_title text,new_year int,new_edition text,new_pub text,detail text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(2092,'De l’algèbre corporelle','Antoine CHAMBERT-LOIR','Algèbre corporelle',2004,'Version du 22 mars 2004',NULL,'Notes de cours : version datée en page 2.'),
(2093,'De l’algèbre','Jean COUGNARD','Compléments d’algèbre',NULL,'Année universitaire 2004–2005',NULL,'Cours de master, deuxième année ; année universitaire sur la page de titre.'),
(2094,'De l’algèbre','Laurent MORET-BAILLY','Algèbre 2 et applications géométriques',NULL,'Dernières corrections : avril 2000',NULL,'Cours de licence, Université de Rennes 1, IRMAR ; date de correction, non date d’édition commerciale.'),
(2095,'De l’analyse complexe','Michèle AUDIN','Analyse complexe',2007,NULL,NULL,'Notes de cours datées du 25 janvier 2007 en page 2.'),
(2096,'De l’analyse fonctionnelle','Jérôme DRONIOU','Topologie, Analyse fonctionnelle',NULL,'Année universitaire 2005–2006',NULL,'Feuille d’exercices d’agrégation, Université de Montpellier II.'),
(2097,'De l’analyse de Fourier','Jean-Pierre CONZE','Analyse de Fourier et applications',2007,NULL,NULL,'Cours daté du 14 mai 2007, Université de Rennes I.'),
(2098,'De l’analyse matricielle',NULL,'De l’analyse matricielle',NULL,NULL,NULL,'Extrait de 7 pages, chapitre 2 sur les polynômes minimal et caractéristique et les sous-espaces caractéristiques. Métadonnées PDF : Rombaldi ; chapitre concordant avec Analyse matricielle de Jean-Étienne Rombaldi. L’édition imprimée exacte de l’extrait n’est pas établie.'),
(2099,'De l’analyse numérique','Olivier BOKANOWSKI','Introduction au traitement du signal',2005,NULL,NULL,'Cours d’agrégation, option modélisation, daté de février 2005.'),
(2100,'Des anneaux et corps','Grégory BERHUY','MATH3001 Rings and Fields',NULL,NULL,NULL,'Notes de cours en anglais ; la date de création PDF ne prouve pas une date de publication.'),
(2101,'Les bases de Schauder','Jean-Pierre CONZE','Bases dans un espace normé',NULL,NULL,NULL,'Notes d’agrégation, Université de Rennes I.'),
(2102,'L’algorithme de Berlekamp',NULL,'La méthode de Berlekamp',NULL,NULL,NULL,'Document anonyme de deux pages ; auteur et date non établis.'),
(2104,'Une bibliographie pour agrégatif',NULL,'Bibliographie pour l’agrégation',NULL,NULL,NULL,'Bibliographie anonyme de six pages ; date de création PDF non utilisée.'),
(2105,'Dix-huit preuves du théorème de Cayley-Hamilton','Michel COSTE','Nous avons testé pour vous 18 démonstrations du théorème de Hamilton-Cayley',2002,NULL,NULL,'Document de préparation à l’agrégation, daté de juin 2002.'),
(2107,'Les chemins en arithmétique','Benoît CLOITRE','Chemins dans un tableau arithmétique',2007,NULL,NULL,'Document daté du 25 juin 2007.'),
(2108,'Autour du théorème chinois','Jean-Marie DIDRY; Pierre-Yves GAILLARD','Chinoiseries',2006,NULL,NULL,'Document daté du 5 janvier 2006 en dernière page.'),
(2109,'L’histoire des mathématiques en France','Marcel BERGER','Cinq siècles de mathématiques en France',2005,NULL,'ADPF','PDF complet : © mai 2005, ADPF ministère des Affaires étrangères ; ISBN 2-914935-38-2 affiché dans l’ouvrage. Identifiant imprimé non attribué au support électronique.'),
(2110,'La construction des foyers d’une conique','Michel COSTE','Construction des foyers d’une ellipse à la règle et au compas',2007,NULL,NULL,'Document daté du 27 juin 2007.'),
(2111,'Une autre construction de ℝ','Rob ARTHAN','The Eudoxus Real Numbers',2004,'arXiv v1',NULL,'arXiv:math/0405454v1 (24 mai 2004), DOI 10.48550/arXiv.math/0405454.'),
(2112,'De la convolution','Walter RUDIN','Factorization in the Group Algebra of the Real Line',1957,NULL,NULL,'Article PNAS 43 (1957), pp. 339–340, DOI 10.1073/pnas.43.4.339.'),
(2113,'Une théorie des corps finis','Hugues RANDRIAM','Introduction à la théorie des corps finis',2004,NULL,NULL,'Brique CQFD, datée du 10 décembre 2004.'),
(2114,'Une introduction à la cryptographie','Jean-Louis POSS','Introduction à la cryptographie',2003,'Version 1.0',NULL,'Version 1.0, juin 2003, page de titre.'),
(2115,'La décomposition de Dunford','Daniel FERRAND','Une méthode effective pour la décomposition de Dunford',2003,'Version révisée',NULL,'Février 2003, Université de Rennes 1. Deux citations originales conservées.'),
(2116,'La dénombrabilité de ℚ','David M. BRADLEY','Counting the Positive Rationals: A Brief Survey',2005,'arXiv v1',NULL,'arXiv:math/0509025 v1 (1er septembre 2005).'),
(2119,'Comment écrire des textes mathématiques','Michèle AUDIN','Conseils aux auteurs de textes mathématiques',1997,NULL,NULL,'Version d’octobre 1997, date sur la dernière page du document lié.'),
(2121,'L’équation fonctionnelle linéaire','Wacław SIERPIŃSKI','Sur l’équation fonctionnelle f(x+y)=f(x)+f(y)',1920,NULL,NULL,'Article Fundamenta Mathematicae 1 (1920), pp. 116–122, DOI 10.4064/fm-1-1-116-122 ; scan du document lié.'),
(2122,'Des équations différentielles','Olivier DEBARRE','Équations différentielles',NULL,NULL,NULL,'Notes de cours ; date de création PDF non utilisée comme date de publication.'),
(2123,'Des équations différentielles ordinaires',NULL,'Équations différentielles ordinaires',NULL,NULL,NULL,'Chapitre III d’un document non identifié, auteur et date non établis.'),
(2124,'Des errata de la première édition des livres de Xavier Gourdon',NULL,'Errata des Gourdon',2008,'Version du 13 juin 2008',NULL,'Compilation anonyme d’errata ; auteur non établi.'),
(2125,'Les exercices proposés aux oraux','Olivier DEBARRE; Yves LASZLO','Questions agrégation',NULL,NULL,NULL,'Recueil de questions, auteurs confirmés sur la première page.'),
(2127,'Des exercices d’intégration','Jérôme DRONIOU','Intégration',NULL,'Année universitaire 2005–2006',NULL,'Feuille d’exercices d’agrégation, Université de Montpellier II.');
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_authors ON COMMIT DROP AS SELECT * FROM authors;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1199 OR (SELECT count(*) FROM book_author)<>3843 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.old_title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.isbn IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=v.id AND i.raw_data->>'title'=v.old_title)) THEN RAISE EXCEPTION 'Source title mismatch'; END IF;
 IF (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1838) IS DISTINCT FROM ARRAY[471,952]::bigint[] OR (SELECT array_agg(author_id ORDER BY position) FROM book_author WHERE book_id=1874) IS DISTINCT FROM ARRAY[1006,1223]::bigint[] OR EXISTS(SELECT FROM book_author WHERE book_id=2098) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=668 AND first_name='Rajeev' AND last_name='MOTWANI') OR NOT EXISTS(SELECT FROM authors WHERE author_id=810 AND first_name='Jean-Étienne' AND last_name='ROMBALDI') OR EXISTS(SELECT FROM authors WHERE last_name ILIKE 'LAZARD') OR NOT EXISTS(SELECT FROM book_record WHERE book_id=1874 AND additional_authors=true AND unresolved_authors IS NULL) THEN RAISE EXCEPTION 'Authority precondition failed'; END IF;
 IF NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=1838 AND i.raw_data->>'reference_key'='Hopcroft, Ullman' AND i.raw_data->>'source_url'='https://github.com/Naereen/Bibliographie-agregation-maths-option-info/blob/main/references.pdf') OR NOT EXISTS(SELECT FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=1874 AND i.raw_data->>'reference_key'='Zanella' AND i.raw_data->>'source_url'='https://github.com/Naereen/Bibliographie-agregation-maths-option-info/blob/main/references.pdf') THEN RAISE EXCEPTION 'Besson source mismatch'; END IF;
END $$;
CREATE TEMP TABLE inserted_authors (LIKE authors INCLUDING DEFAULTS) ON COMMIT DROP;
WITH ins AS (INSERT INTO authors(first_name,last_name) VALUES ('Emmanuel','LAZARD') RETURNING *) INSERT INTO inserted_authors SELECT * FROM ins;
CREATE TEMP TABLE expected_credits (LIKE book_author INCLUDING DEFAULTS) ON COMMIT DROP;
INSERT INTO expected_credits SELECT book_id,author_id,CASE WHEN book_id=1838 AND author_id=952 THEN 3 ELSE position END FROM old_credits;
INSERT INTO expected_credits VALUES (1838,668,2),(2098,810,1);
INSERT INTO expected_credits SELECT 1874,author_id,3 FROM inserted_authors;
UPDATE book_author SET position=3 WHERE book_id=1838 AND author_id=952 AND position=2;
INSERT INTO book_author VALUES (1838,668,2),(2098,810,1);
INSERT INTO book_author SELECT 1874,author_id,3 FROM inserted_authors;
UPDATE book_record SET additional_authors=false WHERE book_id=1874;
UPDATE book_record b SET title=v.new_title,publication_year=v.new_year,edition_label=v.new_edition,publisher=v.new_pub,notes=concat_ws(E'\n',b.notes,v.detail) FROM review_target v WHERE b.book_id=v.id;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) LEFT JOIN review_target v ON v.id=s.book_id WHERE
 CASE WHEN v.id IS NOT NULL THEN (to_jsonb(s)-'title'-'publication_year'-'edition_label'-'publisher'-'notes') IS DISTINCT FROM (to_jsonb(b)-'title'-'publication_year'-'edition_label'-'publisher'-'notes')
 WHEN s.book_id=1874 THEN (to_jsonb(s)-'additional_authors') IS DISTINCT FROM (to_jsonb(b)-'additional_authors') OR b.additional_authors IS DISTINCT FROM false
 ELSE to_jsonb(s) IS DISTINCT FROM to_jsonb(b) END) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id JOIN old_books s USING(book_id) WHERE b.title IS DISTINCT FROM v.new_title OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition OR b.publisher IS DISTINCT FROM v.new_pub OR b.notes IS DISTINCT FROM concat_ws(E'\n',s.notes,v.detail)) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM authors)<>1200 OR EXISTS(SELECT * FROM old_authors EXCEPT SELECT * FROM authors) OR EXISTS(SELECT * FROM authors EXCEPT (SELECT * FROM old_authors UNION ALL SELECT * FROM inserted_authors)) THEN RAISE EXCEPTION 'Unexpected author changes'; END IF;
 IF (SELECT count(*) FROM book_author)<>3846 OR EXISTS(SELECT * FROM expected_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT * FROM book_author EXCEPT SELECT * FROM expected_credits) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t)) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn,notes FROM book WHERE book_id IN (SELECT id FROM review_target) OR book_id IN (1838,1874) ORDER BY book_id;
ROLLBACK;
