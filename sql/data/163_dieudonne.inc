CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 615 AS keep, 2660 AS retire, 2352 AS total,
 1968::integer AS yr, NULL::text AS code, 'Fusion de 2660 sous la troisième édition Hermann de 1968 sur décision éditoriale. Rennes D p. 2 et le jury 2026 p. 164 citent le livre sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(615, '[{"isbn":null,"notes":null,"title":"Algèbre linéaire et géométrie élémentaire","volume":null,"authors":"Jean DIEUDONNÉ","book_id":615,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":615,"position":1,"author_id":285}],[{"url":null,"note":null,"copies":4,"book_id":615,"checked_on":null,"location_id":1}],[["fcafe315-45a8-49e0-a04b-9262eadc379a",{"Auteurs":"DIEUDONNÉ J.","Titre et tomes":"Algèbre linéaire et géométrie élémentaire","Nombre(s) d’exemplaires":"4ex.","Éditeur (extraction OCR)":"Hermann","Transcription OCR complète":"Algèbre linéaire et géométrie élémentaire– 4 ex. Hermann"}]]]'),
(2660, '[{"isbn":null,"notes":null,"title":"Algèbre linéaire et géométrie élémentaire","volume":null,"authors":"Jean DIEUDONNÉ","book_id":2660,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":2660,"position":1,"author_id":285}],null,[["4e306cc5-fdb7-4bf6-bf85-d218e8c48461",{"title":"Algèbre linéaire et géométrie élémentaire","author":"DIEUDONNE J.","publisher":"Hermann"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='3e édition corrigée et augmentée' WHERE book_id=615 AND edition_label IS NULL;
\ir ../diagnostics/check_163_dieudonne.inc
