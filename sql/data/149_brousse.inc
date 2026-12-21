CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 541 AS keep, 2602 AS retire, 2363 AS total,
 1968::integer AS yr, NULL::text AS code, 'Fusion de 2602 sur décision éditoriale. Rennes A p. 4 et le jury 2026 p. 159 ne datent pas le volume. Deuxième édition revue selon ISAE-ENSMA, année confirmée par la BnF cb329343118.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(541, '[{"isbn":null,"notes":null,"title":"Mécanique MP- PC.- Spéciales A. A’. B. B’.","volume":null,"authors":"Pierre BROUSSE","book_id":541,"subject":null,"language":null,"subtitle":null,"publisher":"Armand Colin","edition_label":null,"publication_year":null},[{"book_id":541,"position":1,"author_id":145}],[{"url":null,"note":null,"copies":2,"book_id":541,"checked_on":null,"location_id":1}],[["4adc59e4-a9bd-4190-8352-4a84dbded944",{"Auteurs":"BROUSSE P.","Titre et tomes":"Mécanique MP- PC.- Spéciales A. A’. B. B’.","Nombre(s) d’exemplaires":"2ex.","Éditeur (extraction OCR)":"Armand Colin","Transcription OCR complète":"Mécanique MP- PC.- Spéciales A. A’. B. B’. 2 ex. Armand Colin"}]]]'),
(2602, '[{"isbn":null,"notes":null,"title":"Mécanique MP - PC.- Spéciales A. A''. B. B''.","volume":null,"authors":"Pierre BROUSSE","book_id":2602,"subject":null,"language":null,"subtitle":null,"publisher":"Armand Colin","edition_label":null,"publication_year":null},[{"book_id":2602,"position":1,"author_id":145}],null,[["5da85e9b-2f55-4735-97d9-31c40c21a4d3",{"title":"Mécanique MP - PC.- Spéciales A. A''. B. B''.","author":"BROUSSE P.","publisher":"Armand Colin"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='2e édition revue' WHERE book_id=541 AND edition_label IS NULL;
\ir ../diagnostics/check_149_brousse.inc
