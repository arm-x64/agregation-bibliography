CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 544 AS keep, 2606 AS retire, 2362 AS total,
 1965::integer AS yr, NULL::text AS code, 'Fusion de 2606 sur décision éditoriale. Rennes A p. 4 et le jury 2026 p. 159 ne datent pas le volume. Deuxième édition retenue selon la BnF cb329375942.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(544, '[{"isbn":null,"notes":null,"title":"Cours de Mécanique générale","volume":null,"authors":"Henri CABANNES","book_id":544,"subject":null,"language":null,"subtitle":null,"publisher":"Dunod","edition_label":null,"publication_year":null},[{"book_id":544,"position":1,"author_id":153}],[{"url":null,"note":null,"copies":2,"book_id":544,"checked_on":null,"location_id":1}],[["99bf595f-9fec-47b3-8ca6-9ba1c27ba285",{"Auteurs":"CABANNES H.","Titre et tomes":"Cours de Mécanique générale","Nombre(s) d’exemplaires":"2ex.","Éditeur (extraction OCR)":"Dunod","Transcription OCR complète":"Cours de Mécanique générale– 2 ex. Dunod"}]]]'),
(2606, '[{"isbn":null,"notes":null,"title":"Cours de Mécanique générale","volume":null,"authors":"Henri CABANNES","book_id":2606,"subject":null,"language":null,"subtitle":null,"publisher":"Dunod","edition_label":null,"publication_year":null},[{"book_id":2606,"position":1,"author_id":153}],null,[["d8290a01-07fb-43af-b230-40e04f3a9c0e",{"title":"Cours de Mécanique générale","author":"CABANNES H.","publisher":"Dunod"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='2e édition' WHERE book_id=544 AND edition_label IS NULL;
\ir ../diagnostics/check_150_cabannes.inc
