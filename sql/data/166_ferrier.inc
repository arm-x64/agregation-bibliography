CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 650 AS keep, 2683 AS retire, 2349 AS total,
 1994::integer AS yr, NULL::text AS code, 'Fusion de 2683 sous la deuxième édition Masson de 1994 sur décision éditoriale. Rennes D p. 3 et le jury 2026 p. 167 citent le livre sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(650, '[{"isbn":null,"notes":null,"title":"Mathématiques pour la licence","volume":null,"authors":"Jean-Pierre FERRIER","book_id":650,"subject":null,"language":null,"subtitle":null,"publisher":"Masson","edition_label":null,"publication_year":null},[{"book_id":650,"position":1,"author_id":343}],[{"url":null,"note":null,"copies":2,"book_id":650,"checked_on":null,"location_id":1}],[["81617944-2f24-4498-bcbe-7b9b9393c22b",{"Auteurs":"FERRIER J.P.","Titre et tomes":"Mathématiques pour la licence","Nombre(s) d’exemplaires":"2ex.","Éditeur (extraction OCR)":"Masson","Transcription OCR complète":"Mathématiques pour la licence– 2 ex. Masson"}]]]'),
(2683, '[{"isbn":null,"notes":null,"title":"Mathématiques pour la licence","volume":null,"authors":"Jean-Pierre FERRIER","book_id":2683,"subject":null,"language":null,"subtitle":null,"publisher":"Masson","edition_label":null,"publication_year":null},[{"book_id":2683,"position":1,"author_id":343}],null,[["a25174b6-1db0-43bd-b685-331de8366673",{"title":"Mathématiques pour la licence","author":"FERRIER J.P.","publisher":"Masson"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='2e édition revue et augmentée' WHERE book_id=650 AND edition_label IS NULL;
\ir ../diagnostics/check_166_ferrier.inc
