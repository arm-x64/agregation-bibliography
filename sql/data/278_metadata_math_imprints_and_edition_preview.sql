BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_edition text,new_pub text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(417,'Algèbre Linéaire : Réduction des endomorphismes','Roger MANSUY; Rached MNEIMNÉ',NULL,'De Boeck Supérieur',2022,'3e édition'),
(1164,'Théorie de l''intégration : cours et exercices','Marc BRIANE; Gilles PAGÈS',NULL,'Vuibert',NULL,NULL),
(1165,'Calcul intégral','Henri BUCHWALTER',NULL,'Ellipses',NULL,NULL),
(1166,'Éléments de théorie des groupes','Josette CALAIS','3','PUF',1998,'3e édition'),
(1167,'Anneaux-corps. Volume 1 : éléments de théorie des anneaux','Josette CALAIS',NULL,'PUF',NULL,NULL),
(1169,'Probabilité. Exercices corrigés L3-M1','Hervé CARRIEU',NULL,'EDP Sciences',NULL,NULL),
(1170,'Théorie élémentaire des fonctions analytiques d''une ou plusieurs variables complexes','Henri CARTAN',NULL,'Hermann',NULL,NULL),
(1171,'Cours de calcul différentiel avec exercices. Mathématiques. Master I et II, Agrégation','Henri CARTAN',NULL,'Hermann',NULL,NULL),
(1176,'Probability Theory – Independence, Interchangeability, Martingales','Yuan Shih CHOW; Henry TEICHER','2','Springer',1988,'2nd edition'),
(1183,'Analyse combinatoire. Tome 1','Louis COMTET',NULL,'PUF',NULL,NULL),
(1184,'Analyse combinatoire. Tome 2','Louis COMTET',NULL,'PUF',NULL,NULL),
(1185,'Introduction à l''algorithmique. Cours et exercices','Thomas H. CORMEN; Charles E. LEISERSON; Ronald L. RIVEST; Clifford STEIN','2','Dunod',2002,'2e édition'),
(1187,'Analyse numérique des équations différentielles','Michel CROUZEIX; Alain-Louis MIGNOT',NULL,'Masson',NULL,NULL),
(1188,'Merveilleux nombres premiers. Voyage au cœur de l''arithmétique','Jean-Paul DELAHAYE',NULL,'Belin / Pour la science',NULL,NULL),
(1190,'Théorie des groupes','Jean DELCOURT',NULL,'Dunod',NULL,NULL),
(1191,'Géométrie affine et euclidienne. CAPES de mathématiques','Claude DELODE',NULL,'Dunod',NULL,NULL),
(1194,'Mathématiques tout en un. 1ère année MPSI-PCSI. Cours et exercices corrigés','Claude DESCHAMPS; André WARUSFEL',NULL,'Dunod',NULL,NULL),
(1195,'Mathématiques tout en un. 2ème année MP. Cours et exercices corrigés','Claude DESCHAMPS; André WARUSFEL',NULL,'Dunod',NULL,NULL),
(1200,'Topologie générale','Jacques DIXMIER',NULL,'PUF',NULL,NULL),
(1204,'Probability: Theory and Examples','Rick DURRETT','3','Duxbury Press',NULL,'3rd edition'),
(1205,'Théorie des nombres. Cours et exercices corrigés','Daniel DUVERNEY','2','Dunod',2007,'2e édition'),
(1209,'Partial Differential Equations','Lawrence C. EVANS',NULL,'American Mathematical Society',NULL,NULL),
(1210,'Équation diophantienne du second degré','Alain FAISANT',NULL,'Hermann',NULL,NULL),
(1213,'Dictionnaire d''exercices d''analyse : calcul intégral','Jean-Pierre FERRIER; Pierre RABOIN',NULL,'Ellipses',NULL,NULL),
(1214,'Dictionnaire d''exercices d''analyse : topologie et calcul différentiel','Jean-Pierre FERRIER; Pierre RABOIN',NULL,'Ellipses',NULL,NULL),
(1215,'Analyse numérique. Algorithmes et étude mathématique. Cours et exercices corrigés','Francis FILBET',NULL,'Dunod',NULL,NULL),
(1217,'Exercices de mathématiques. Oraux X-ENS : Algèbre 2','Serge FRANCINOU; Hervé GIANELLA; Serge NICOLAS',NULL,'Cassini',NULL,NULL),
(1219,'Exercices de mathématiques. Oraux X-ENS : Algèbre 3','Serge FRANCINOU; Hervé GIANELLA',NULL,'Cassini',NULL,NULL),
(1227,'Cours et exercices en vue des applications : Probabilités','Valérie GIRARDIN; Nikolaos LIMNIOS',NULL,'Vuibert',NULL,NULL),
(1231,'Géométrie. Tome 5 : Arcs et nappes','Bernard GOSTIAUX',NULL,'PUF',NULL,NULL),
(1232,'Maths en tête : Algèbre','Xavier GOURDON',NULL,'Ellipses',NULL,NULL),
(1233,'Maths en tête : Analyse','Xavier GOURDON',NULL,'Ellipses',NULL,NULL);
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE new_credit ON COMMIT DROP AS SELECT 1219::bigint AS book_id,a.author_id,3 AS position FROM authors a JOIN book_author b USING(author_id) WHERE b.book_id=661 AND a.first_name='Serge' AND a.last_name='NICOLAS' AND a.suffix IS NULL;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1188 OR (SELECT count(*) FROM book_author)<>3802 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF (SELECT count(*) FROM new_credit)<>1 OR EXISTS(SELECT FROM new_credit n JOIN old_credits o USING(book_id) WHERE n.author_id=o.author_id OR n.position=o.position) THEN RAISE EXCEPTION 'Existing Nicolas credit or ambiguity'; END IF;
END $$;
UPDATE book_record b SET publisher=v.new_pub,publication_year=v.new_year,edition_label=v.new_edition FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT * FROM new_credit;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publisher'-'publication_year'-'edition_label') IS DISTINCT FROM (to_jsonb(b)-'publisher'-'publication_year'-'edition_label') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publisher IS DISTINCT FROM v.new_pub OR b.publication_year IS DISTINCT FROM v.new_year OR b.edition_label IS DISTINCT FROM v.new_edition) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3803 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT * FROM new_credit)) OR EXISTS(SELECT * FROM new_credit EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credits changed'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t

 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
