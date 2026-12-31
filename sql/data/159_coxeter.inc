CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 595 AS keep, 2637 AS retire, 2356 AS total,
 1989::integer AS yr, NULL::text AS code, 'Fusion de 2637 sous la deuxième édition Wiley de 1989 sur décision éditoriale. Rennes A p. 5 et le jury 2026 p. 163 citent le livre sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(595, '[{"isbn":null,"notes":null,"title":"Introduction to Geometry","volume":null,"authors":"Harold Scott MacDonald COXETER","book_id":595,"subject":null,"language":null,"subtitle":null,"publisher":"John Wiley","edition_label":null,"publication_year":null},[{"book_id":595,"position":1,"author_id":238}],[{"url":null,"note":null,"copies":1,"book_id":595,"checked_on":null,"location_id":1}],[["bed4491c-26c2-4b74-9daf-e175a6f181ea",{"Auteurs":"COXETER H.S.M.","Titre et tomes":"Introduction to Geometry","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"John Wiley","Transcription OCR complète":"Introduction to Geometry– 1 ex. John Wiley"}]]]'),
(2637, '[{"isbn":null,"notes":null,"title":"Introduction to Geometry","volume":null,"authors":"Harold Scott MacDonald COXETER","book_id":2637,"subject":null,"language":null,"subtitle":null,"publisher":"John Wiley","edition_label":null,"publication_year":null},[{"book_id":2637,"position":1,"author_id":238}],null,[["7b23b2eb-da0a-4233-99c4-a7393b7d260a",{"title":"Introduction to Geometry","author":"COXETER H.S.M.","publisher":"John Wiley"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='2e édition' WHERE book_id=595 AND edition_label IS NULL;
\ir ../diagnostics/check_159_coxeter.inc
