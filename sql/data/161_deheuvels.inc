CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 601 AS keep, 2644 AS retire, 2354 AS total,
 1980::integer AS yr, NULL::text AS code, 'Fusion de 2644 sous la parution PUF de 1980 sur décision éditoriale. Rennes D p. 1 et le jury 2026 p. 163 citent le livre sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(601, '[{"isbn":null,"notes":null,"title":"L’intégrale","volume":null,"authors":"Paul DEHEUVELS","book_id":601,"subject":null,"language":null,"subtitle":null,"publisher":"PUF","edition_label":null,"publication_year":null},[{"book_id":601,"position":1,"author_id":261}],[{"url":null,"note":null,"copies":4,"book_id":601,"checked_on":null,"location_id":1}],[["6af133c7-c1d5-41ef-a1a9-b222f61a2253",{"Auteurs":"DEHEUVELS P.","Titre et tomes":"L’intégrale","Nombre(s) d’exemplaires":"4ex.","Éditeur (extraction OCR)":"PUF","Transcription OCR complète":"L’intégrale– 4 ex. PUF"}]]]'),
(2644, '[{"isbn":null,"notes":null,"title":"L''intégrale","volume":null,"authors":"Paul DEHEUVELS","book_id":2644,"subject":null,"language":null,"subtitle":null,"publisher":"PUF","edition_label":null,"publication_year":null},[{"book_id":2644,"position":1,"author_id":261}],null,[["41fc1cab-189a-46b1-b78f-c4cb0fb73acc",{"title":"L''intégrale","author":"DEHEUVELS P.","publisher":"PUF"}]]]');
\ir verified_print_pair.inc
DO $$
BEGIN
 UPDATE book_record SET publication_year=1986 WHERE book_id=2645 AND publication_year IS NULL;
 IF NOT FOUND THEN RAISE EXCEPTION 'Expected undated Que sais-je record'; END IF;
END $$;
SELECT book_id, publisher, publication_year FROM book WHERE book_id IN (601,2645);
\ir ../diagnostics/check_161_deheuvels.inc
