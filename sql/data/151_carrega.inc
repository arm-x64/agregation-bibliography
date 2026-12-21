CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 553 AS keep, 2609 AS retire, 2361 AS total,
 2001::integer AS yr, '9782705614492'::text AS code, 'Fusion de 2609 sur décision éditoriale. Rennes A p. 4 et le jury 2026 p. 160 ne datent pas le volume. Nouvelle édition augmentée retenue selon la BnF cb37710532r et le jury interne 2020 p. 49.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(553, '[{"isbn":null,"notes":null,"title":"Théorie des corps","volume":null,"authors":"Jean-Claude CARREGA","book_id":553,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":553,"position":1,"author_id":164}],[{"url":null,"note":null,"copies":1,"book_id":553,"checked_on":null,"location_id":1}],[["618ec1dc-c110-417a-b0b3-76e9d47fa51b",{"Auteurs":"CARREGA J.C.","Titre et tomes":"Théorie des corps","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"Hermann","Transcription OCR complète":"Théorie des corps– 1 ex. Hermann"}]]]'),
(2609, '[{"isbn":null,"notes":null,"title":"Théorie des corps","volume":null,"authors":"Jean-Claude CARREGA","book_id":2609,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":2609,"position":1,"author_id":164}],null,[["4323bea6-b674-4351-a70c-befd76ee5f56",{"title":"Théorie des corps","author":"CARREGA J-C.","publisher":"Hermann"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='Nouvelle édition augmentée' WHERE book_id=553 AND edition_label IS NULL;
\ir ../diagnostics/check_151_carrega.inc
