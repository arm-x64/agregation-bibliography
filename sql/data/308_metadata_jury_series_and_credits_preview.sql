BEGIN;
CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_volume text,old_pub text,new_year int,isbn text UNIQUE) ON COMMIT DROP;
INSERT INTO review_target VALUES
(472,'Cours de Mathématiques','Jean-Marie ARNAUDIÈS; Henri FRAYSSE','4. Algèbre bilinéaire et géométrie','Dunod',1990,'9782040165505'),
(503,'Géométrie','Marcel BERGER','Index','Cédic/Nathan',NULL,'9782712407063'),
(506,'Géométrie','Marcel BERGER','3. Convexes et polytopes, polyèdres réguliers, aires et volumes','Cédic/Nathan',1978,'9782712407032'),
(507,'Géométrie','Marcel BERGER','4. Formes quadratiques, quadriques et coniques','Cédic/Nathan',1978,'9782712407049'),
(508,'Géométrie','Marcel BERGER','5. La sphère pour elle-même, géométrie hyperbolique, l’espace des sphères','Cédic/Nathan',NULL,'9782712407056'),
(514,'Groupes finis, journées X-UPS 2000','Nicole BERLINE; Claude SABBAH',NULL,'Éditions de l’X',NULL,'9782730207515'),
(523,'Distributions','Nino BOCCARA',NULL,'Ellipses',1997,'9782729847791'),
(527,'Cours d’analyse','Jean-Michel BONY',NULL,'Éditions de l’X',2001,'9782730207751'),
(528,'Méthodes mathématiques pour les sciences physiques','Jean-Michel BONY',NULL,'Éditions de l’X',2001,'9782730208413'),
(529,'Graphes et combinatoire','Francette BORIES-LONGUET',NULL,'Ellipses',2015,'9782340005402'),
(542,'Algèbre linéaire','Robert CABANE; Christian LEBOEUF','1. Espaces vectoriels , Polynômes','Ellipses',1987,'9782729887049'),
(543,'Algèbre linéaire','Robert CABANE; Christian LEBOEUF','2. Matrices et réduction','Ellipses',1990,'9782729890292'),
(2556,'Cours de Mathématiques : Algèbre bilinéaire et géométrie','Jean-Marie ARNAUDIÈS; Henri FRAYSSE',NULL,'Dunod',1990,NULL),
(2604,'Algèbre linéaire : Espaces vectoriels, Polynômes','Robert CABANE; Christian LEBOEUF',NULL,'Ellipses',1987,NULL),
(2605,'Algèbre linéaire : Matrices et réduction','Robert CABANE; Christian LEBOEUF',NULL,'Ellipses',1990,NULL);
CREATE TEMP TABLE roster ON COMMIT DROP AS SELECT 529::bigint AS id,2::int AS position,a.author_id FROM authors a JOIN book_author ba USING(author_id) WHERE a.first_name='Jorge Luis' AND a.last_name='RAMÍREZ ALFONSÍN' AND a.suffix IS NULL AND ba.book_id=1834;
CREATE TEMP TABLE old_credits ON COMMIT DROP AS SELECT * FROM book_author;
CREATE TEMP TABLE old_books ON COMMIT DROP AS SELECT * FROM book_record;
CREATE TEMP TABLE protected ON COMMIT DROP AS
SELECT 'imports' AS kind,md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) AS hash FROM import_row t
UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3858 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF (SELECT count(*) FROM roster)<>1 OR EXISTS(SELECT FROM roster r JOIN old_credits o ON o.book_id=r.id AND (o.author_id=r.author_id OR o.position=r.position)) THEN RAISE EXCEPTION 'Roster authority or position mismatch'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS DISTINCT FROM v.old_pub OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL OR b.volume IS DISTINCT FROM v.old_volume) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id<>v.id WHERE (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=10 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),9)=substring(v.isbn FROM 4 FOR 9)) OR (length(regexp_replace(b.isbn,'[[:space:]-]','','g'))=13 AND left(regexp_replace(b.isbn,'[[:space:]-]','','g'),12)=left(v.isbn,12))) THEN RAISE EXCEPTION 'ISBN equivalent already exists'; END IF;
 IF EXISTS(SELECT FROM review_target v WHERE v.isbn IS NOT NULL AND (v.isbn !~ '^97[89][0-9]{10}$' OR (SELECT sum(substring(v.isbn FROM i FOR 1)::int * CASE WHEN i%2=0 THEN 3 ELSE 1 END) FROM generate_series(1,13) i)%10<>0)) THEN RAISE EXCEPTION 'Invalid ISBN'; END IF;
END $$;
UPDATE book_record b SET publication_year=v.new_year,isbn=v.isbn FROM review_target v WHERE b.book_id=v.id;
INSERT INTO book_author(book_id,author_id,position) SELECT id,author_id,position FROM roster;
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR EXISTS(SELECT FROM old_books s FULL JOIN book_record b USING(book_id) WHERE (to_jsonb(s)-'publication_year'-'isbn') IS DISTINCT FROM (to_jsonb(b)-'publication_year'-'isbn') OR (NOT EXISTS(SELECT FROM review_target v WHERE v.id=s.book_id) AND to_jsonb(s) IS DISTINCT FROM to_jsonb(b))) THEN RAISE EXCEPTION 'Unexpected catalogue changes'; END IF;
 IF EXISTS(SELECT FROM review_target v JOIN book_record b ON b.book_id=v.id WHERE b.publication_year IS DISTINCT FROM v.new_year OR b.isbn IS DISTINCT FROM v.isbn) THEN RAISE EXCEPTION 'Target update failed'; END IF;
 IF (SELECT count(*) FROM book_author)<>3859 OR EXISTS(SELECT * FROM old_credits EXCEPT SELECT * FROM book_author) OR EXISTS(SELECT book_id,author_id,position FROM book_author EXCEPT (SELECT book_id,author_id,position FROM old_credits UNION ALL SELECT id,author_id,position FROM roster)) OR EXISTS(SELECT id,author_id,position FROM roster EXCEPT SELECT book_id,author_id,position FROM book_author) THEN RAISE EXCEPTION 'Unexpected credit changes'; END IF;
 IF NOT EXISTS(SELECT FROM book WHERE book_id=529 AND authors='Francette BORIES-LONGUET; Jorge Luis RAMÍREZ ALFONSÍN') THEN RAISE EXCEPTION 'Unexpected roster'; END IF;
 IF EXISTS(SELECT * FROM protected EXCEPT (
 SELECT 'imports',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM import_row t
 UNION ALL SELECT 'citations',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_source t
 UNION ALL SELECT 'inventory',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM book_availability t
 UNION ALL SELECT 'authors',md5(string_agg(to_jsonb(t)::text,chr(10) ORDER BY to_jsonb(t)::text COLLATE "C")) FROM authors t
 )) THEN RAISE EXCEPTION 'Protected data changed'; END IF;
END $$;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (SELECT id FROM review_target) ORDER BY book_id;
ROLLBACK;
