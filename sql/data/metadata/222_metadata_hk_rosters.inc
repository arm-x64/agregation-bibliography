CREATE TEMP TABLE roster_target(id bigint PRIMARY KEY,title text,isbn text,year int,barrier_position int) ON COMMIT DROP;
INSERT INTO roster_target VALUES
(1880,'Annales 2022 – PC Mathématiques et Informatique','9782351413951',2022,3),
(1882,'Annales 2021 – MP Mathématiques et Informatique','9782351413821',2021,3);
CREATE TEMP TABLE roster_credit(id bigint,position int,first_name text,last_name text,PRIMARY KEY(id,position)) ON COMMIT DROP;
INSERT INTO roster_credit VALUES
(1880,1,'Virgile','ANDREANI'),
(1880,2,'William','AUFORT'),
(1880,3,'Antoine','BARRIER'),
(1880,4,'Pierre','BOSCH'),
(1880,5,'Céline','CHEVALIER'),
(1880,6,'Thierry','LIMOGES'),
(1880,7,'Florian','METZGER'),
(1880,8,'David','MICHEL'),
(1880,9,'Tristan','POULLAOUEC'),
(1880,10,'Mickaël','PROFETA'),
(1880,11,'Vincent','PUYHAUBERT'),
(1880,12,'Cyril','RAVAT'),
(1882,1,'Virgile','ANDREANI'),
(1882,2,'William','AUFORT'),
(1882,3,'Antoine','BARRIER'),
(1882,4,'Jean-Paul','BONNET'),
(1882,5,'Sélim','CORNET'),
(1882,6,'Julien','DUMONT'),
(1882,7,'Christophe','FISZKA'),
(1882,8,'Titouan','LECLERCQ'),
(1882,9,'Pacôme','LUTON'),
(1882,10,'Florian','METZGER'),
(1882,11,'Angèle','NICLAS'),
(1882,12,'Tristan','POULLAOUEC'),
(1882,13,'Mickaël','PROFETA'),
(1882,14,'Vincent','PUYHAUBERT'),
(1882,15,'Cyril','RAVAT'),
(1882,16,'Jean','STARYNKÉVITCH'),
(1882,17,'Bertrand','WIEL');
\ir shared/snapshot_authors_and_credits.inc
DO $$
BEGIN
 IF (SELECT count(*) FROM book_record)<>2310 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211 OR (SELECT count(*) FROM book_availability)<>564 OR (SELECT count(*) FROM authors)<>1139 OR (SELECT count(*) FROM book_author)<>3504 THEN RAISE EXCEPTION 'Unexpected checkpoint'; END IF;
 IF NOT EXISTS(SELECT FROM authors WHERE author_id=67 AND first_name='Antoine' AND last_name='BARRIER' AND suffix IS NULL) THEN RAISE EXCEPTION 'Original authority changed'; END IF;
 IF EXISTS(SELECT FROM roster_target v LEFT JOIN book_record b ON b.book_id=v.id WHERE b.book_id IS NULL OR b.title IS DISTINCT FROM v.title OR b.isbn IS DISTINCT FROM v.isbn OR b.publication_year IS DISTINCT FROM v.year OR b.publisher IS DISTINCT FROM 'H&K' OR NOT b.additional_authors OR b.unresolved_authors IS NOT NULL OR (SELECT count(*) FROM book_author a WHERE a.book_id=v.id)<>1 OR NOT EXISTS(SELECT FROM book_author a WHERE a.book_id=v.id AND a.author_id=67 AND a.position=1)) THEN RAISE EXCEPTION 'Roster precondition failed'; END IF;
 IF EXISTS(SELECT FROM roster_credit v WHERE (SELECT count(*) FROM authors a WHERE a.first_name=v.first_name AND a.last_name=v.last_name AND a.suffix IS NULL)>1) THEN RAISE EXCEPTION 'Exact-author ambiguity'; END IF;
END $$;
\ir shared/apply_hk_roster.inc
