CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 669 AS keep, 2699 AS retire, 2346 AS total,
 1996::integer AS yr, NULL::text AS code,
 'Décision éditoriale A : rattacher les citations du jury 2026 (p. 168) et de Rennes 2007 à la première édition Springer de 1996. Le jury ne précise pas son édition. ISBN non attribué.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(669, '[{"isbn":null,"notes":null,"title":"A polynomial approach to linear algebra","volume":null,"authors":"Paul A. FUHRMANN","book_id":669,"subject":null,"language":null,"subtitle":null,"publisher":"Springer","edition_label":null,"publication_year":null},[{"book_id":669,"position":1,"author_id":369}],[{"url":null,"note":null,"copies":1,"book_id":669,"checked_on":null,"location_id":1}],[["8ceb32fe-5051-493b-b9fe-ae374b21abf3",{"Auteurs":"FUHRMANN P.","Titre et tomes":"A polynomial approach to linear algebra","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"Springer","Transcription OCR complète":"A polynomial approach to linear algebra– 1 ex. Springer"}]]]'),
(2699, '[{"isbn":null,"notes":null,"title":"A polynomial approach to linear algebra","volume":null,"authors":"Paul A. FUHRMANN","book_id":2699,"subject":null,"language":null,"subtitle":null,"publisher":"Springer","edition_label":null,"publication_year":null},[{"book_id":2699,"position":1,"author_id":369}],null,[["66275af5-14ff-47d1-9935-125026496f5e",{"title":"A polynomial approach to linear algebra","author":"FUHRMANN P. A.","publisher":"Springer"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='1re édition' WHERE book_id=669 AND edition_label IS NULL;
\ir ../diagnostics/check_173_fuhrmann.inc
