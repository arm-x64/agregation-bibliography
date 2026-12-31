CREATE TEMP TABLE review_target(id bigint PRIMARY KEY,title text,credit text,old_edition text,new_year integer,new_edition text) ON COMMIT DROP;
INSERT INTO review_target VALUES
(3004,'Agrégation externe de mathématiques : Analyse numérique','Franck BOYER','Ressource en ligne',2014,'Polycopié en ligne, version du 14 octobre 2014'),
(3005,'Équations différentielles ordinaires','Franck BOYER','Ressource en ligne',2017,'Polycopié en ligne, version du 19 octobre 2017'),
(3011,'Équations différentielles L3 mathématiques','Raphaël DANCHIN','Ressource en ligne',2011,'Cours de L3 en ligne, année 2010–2011, version 2011'),
(3021,'Méthodes numériques, optimisation','Amic FROUVELLE','Ressource en ligne',2017,'Cours de L3 en ligne, semestre 2, 2016–2017, version du 5 mai 2017'),
(3027,'Méthodes numériques, optimisation','David GONTIER','Ressource en ligne',NULL,'Polycopié de L3 en ligne (cours 2017–2020)'),
(3036,'Analyse fonctionnelle','Laurent LAZZARINI','Polycopié du cours d’agrégation 2021',2021,'Polycopié du cours d’agrégation 2021'),
(3041,'Topologie, analyse fonctionnelle','Étienne MATHERON','Ressource en ligne',NULL,'Notes de cours en ligne'),
(3042,'Analyse complexe','Vincent MINERBE','Ressource en ligne',NULL,'Cours de licence 3, 3M266, année 2017–2018 (en ligne)'),
(3047,'La suite logistique et le chaos','Daniel PERRIN','Ressource en ligne',NULL,'Texte de conférence en ligne');
\ir shared/snapshot_books.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1203 OR (SELECT count(*) FROM book_author)<>3857 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF EXISTS(SELECT FROM review_target v LEFT JOIN book b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.authors IS DISTINCT FROM v.credit OR b.publisher IS NOT NULL OR b.isbn IS NOT NULL OR b.publication_year IS NOT NULL OR b.edition_label IS DISTINCT FROM v.old_edition) THEN RAISE EXCEPTION 'Target precondition failed'; END IF;
END $$;
\ir shared/apply_year_edition.inc
