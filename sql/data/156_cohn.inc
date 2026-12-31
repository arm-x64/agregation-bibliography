CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 583 AS keep, 2627 AS retire, 2358 AS total,
 1982::integer AS yr, NULL::text AS code, 'Fusion de 2627 sous la deuxième édition Wiley de 1982 sur décision éditoriale. Rennes A p. 5 et le jury 2026 p. 162 citent le volume 1 sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(583, '[{"isbn":null,"notes":null,"title":"Algebra Volume 1","volume":null,"authors":"Paul M. COHN","book_id":583,"subject":null,"language":null,"subtitle":null,"publisher":"John Wiley","edition_label":null,"publication_year":null},[{"book_id":583,"position":1,"author_id":210}],[{"url":null,"note":null,"copies":1,"book_id":583,"checked_on":null,"location_id":1}],[["20d88c6d-8e8a-4090-99be-1a6dd559a654",{"Auteurs":"COHN P.M.","Titre et tomes":"Algebra Volume 1","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"John Wiley","Transcription OCR complète":"Algebra Volume 1– 1 ex. John Wiley"}]]]'),
(2627, '[{"isbn":null,"notes":null,"title":"Algebra Volume 1","volume":null,"authors":"Paul M. COHN","book_id":2627,"subject":null,"language":null,"subtitle":null,"publisher":"John Wiley","edition_label":null,"publication_year":null},[{"book_id":2627,"position":1,"author_id":210}],null,[["beb73950-b0d0-4b76-90ce-eb79dd75bb30",{"title":"Algebra Volume 1","author":"COHN P.M.","publisher":"John Wiley"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='2e édition' WHERE book_id=583 AND edition_label IS NULL;
\ir ../diagnostics/check_156_cohn.inc
