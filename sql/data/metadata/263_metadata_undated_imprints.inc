CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,new_pub text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(58,'Convexité dans les espaces fonctionnels','Françoise DEMENGEL; Gilbert DEMENGEL','Ellipses'),
(60,'Analyse numérique des EDP','Laurent DI MENZA','Cassini'),
(67,'Analyse sur les groupes de Lie','Jacques FARAUT','Calvage & Mounet'),
(85,'Thèmes de géométrie','Rémi GOBLOT','Masson'),
(87,'Topologie et analyse fonctionnelle','Stéphane GONNORD; Nicolas TOSEL','Ellipses'),
(99,'Coniques projectives, affines et métriques','Bruno INGRAO','Calvage & Mounet'),
(401,'Convexité dans les espaces fonctionnels','Françoise DEMENGEL; Gilbert DEMENGEL','Ellipses'),
(1199,'Analyse numérique des EDP','Laurent DI MENZA','Cassini'),
(1212,'Analyse sur les groupes de Lie. Une introduction','Jacques FARAUT','Calvage & Mounet'),
(1229,'Thèmes d''analyse : Calcul différentiel','Stéphane GONNORD; Nicolas TOSEL','Ellipses'),
(1230,'Thèmes d''analyse : Topologie et analyse fonctionnelle','Stéphane GONNORD; Nicolas TOSEL','Ellipses'),
(1757,'Calcul Différentiel','Stéphane GONNORD; Nicolas TOSEL','Ellipses'),
(3118,'Calcul différentiel : Thèmes d’analyse pour l’agrégation','Stéphane GONNORD; Nicolas TOSEL','Ellipses');
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1178 OR (SELECT count(*) FROM book_author)<>3739 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS NOT NULL) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
\ir shared/apply_publisher.inc
