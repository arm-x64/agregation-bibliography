CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 617 AS keep, 2659 AS retire, 2350 AS total,
 1967::integer AS yr, NULL::text AS code, 'Fusion de 2659 sous la troisième édition Hermann de 1967 sur décision éditoriale. Rennes D p. 1 et le jury 2026 p. 164 citent le livre sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(617, '[{"isbn":null,"notes":null,"title":"Sur les groupes classiques","volume":null,"authors":"Jean DIEUDONNÉ","book_id":617,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":617,"position":1,"author_id":285}],[{"url":null,"note":null,"copies":1,"book_id":617,"checked_on":null,"location_id":1}],[["0dfd500f-47ce-45fa-9f26-a86cbeebac3f",{"Auteurs":"DIEUDONNÉ J.","Titre et tomes":"Sur les groupes classiques","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"Hermann","Transcription OCR complète":"Sur les groupes classiques– 1 ex. Hermann"}]]]'),
(2659, '[{"isbn":null,"notes":null,"title":"Sur les groupes classiques","volume":null,"authors":"Jean DIEUDONNÉ","book_id":2659,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":2659,"position":1,"author_id":285}],null,[["5533ef98-fa58-4ea6-bc26-c200ce3ce0f6",{"title":"Sur les groupes classiques","author":"DIEUDONNE J.","publisher":"Hermann"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='3e édition revue et corrigée' WHERE book_id=617 AND edition_label IS NULL;
\ir ../diagnostics/check_165_groupes.inc
