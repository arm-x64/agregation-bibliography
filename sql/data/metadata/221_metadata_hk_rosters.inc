CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,isbn text,year int,barrier_position int) ON COMMIT DROP;
INSERT INTO roster_target VALUES
(1878,'Annales 2025 – MP Mathématiques et Informatique','9782351414224',2025,2),
(1879,'Annales 2024 – MP Mathématiques et Informatique','9782351414149',2024,2),
(1881,'Annales 2022 – MP Mathématiques et Informatique','9782351413937',2022,4);
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(1878,1,'William','AUFORT'),
(1878,2,'Antoine','BARRIER'),
(1878,3,'Jason','BRIDOUX'),
(1878,4,'Sélim','CORNET'),
(1878,5,'Vincent','DANJEAN'),
(1878,6,'Christophe','FISZKA'),
(1878,7,'Sarah','HOUDAIGOUI'),
(1878,8,'Loïc','JEAN'),
(1878,9,'Pierrick','LE VOURC''H'),
(1878,10,'Titouan','LECLERCQ'),
(1878,11,'Thierry','LIMOGES'),
(1878,12,'Benjamin','MONMEGE'),
(1878,13,'Théotime','MOUTTE'),
(1878,14,'Mickaël','PROFETA'),
(1878,15,'Vincent','PUYHAUBERT'),
(1878,16,'Cyril','RAVAT'),
(1878,17,'Quentin','VERMANDE'),
(1879,1,'William','AUFORT'),
(1879,2,'Antoine','BARRIER'),
(1879,3,'Céline','CHEVALIER'),
(1879,4,'Sélim','CORNET'),
(1879,5,'Pierre','FAUGÈRE'),
(1879,6,'Christophe','FISZKA'),
(1879,7,'Sarah','HOUDAIGOUI'),
(1879,8,'Pierrick','LE VOURC''H'),
(1879,9,'Victor','LLORCA'),
(1879,10,'Florian','METZGER'),
(1879,11,'Mickaël','PROFETA'),
(1879,12,'Vincent','PUYHAUBERT'),
(1879,13,'Cyril','RAVAT'),
(1879,14,'Guillaume','SOENEN'),
(1879,15,'Bertrand','WIEL'),
(1879,16,'Youssef','YJJOU'),
(1881,1,'Virgile','ANDREANI'),
(1881,2,'Hicham','ASSAKAF'),
(1881,3,'William','AUFORT'),
(1881,4,'Antoine','BARRIER'),
(1881,5,'Jean-Paul','BONNET'),
(1881,6,'Christophe','FISZKA'),
(1881,7,'Julie','GAUTHIER'),
(1881,8,'Florian','METZGER'),
(1881,9,'Benjamin','MONMEGE'),
(1881,10,'Angèle','NICLAS'),
(1881,11,'Mickaël','PROFETA'),
(1881,12,'Vincent','PUYHAUBERT'),
(1881,13,'Cyril','RAVAT'),
(1881,14,'Jean','STARYNKÉVITCH');
\ir shared/snapshot_authors_and_credits.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1110 OR (SELECT count(*) FROM book_author)<>3460 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=67 AND first_name='Antoine' AND last_name='BARRIER' AND suffix IS NULL) THEN RAISE EXCEPTION 'Original authority changed'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS DISTINCT FROM v.isbn OR b.publication_year IS DISTINCT FROM v.year OR b.publisher IS DISTINCT FROM 'H&K' OR NOT b.additional_authors OR b.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1 OR NOT EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id AND a.author_id=67 AND a.position=1)) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
\ir shared/apply_hk_roster.inc
