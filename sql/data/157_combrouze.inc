CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 589 AS keep, 2629 AS retire, 2357 AS total,
 1993::integer AS yr, NULL::text AS code, 'Fusion de 2629 sous le tome 1 de 1993 sur décision éditoriale. Rennes A p. 5 et le jury 2026 p. 162 citent les PUF sans tome ni date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(589, '[{"isbn":null,"notes":null,"title":"Probabilités et statistiques","volume":null,"authors":"Alain COMBROUZE","book_id":589,"subject":null,"language":null,"subtitle":null,"publisher":"PUF","edition_label":null,"publication_year":null},[{"book_id":589,"position":1,"author_id":217}],[{"url":null,"note":null,"copies":1,"book_id":589,"checked_on":null,"location_id":1}],[["95dec699-844a-4735-947f-14d068c779fa",{"Auteurs":"COMBROUZE A.","Titre et tomes":"Probabilités et statistiques","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"PUF","Transcription OCR complète":"Probabilités et statistiques– 1 ex. PUF"}]]]'),
(2629, '[{"isbn":null,"notes":null,"title":"Probabilités et statistiques","volume":null,"authors":"Alain COMBROUZE","book_id":2629,"subject":null,"language":null,"subtitle":null,"publisher":"PUF","edition_label":null,"publication_year":null},[{"book_id":2629,"position":1,"author_id":217}],null,[["a42a1251-f939-427b-bc3b-5a7dfce59c78",{"title":"Probabilités et statistiques","author":"COMBROUZE A.","publisher":"PUF"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET volume='1' WHERE book_id=589 AND volume IS NULL;
\ir ../diagnostics/check_157_combrouze.inc
