CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 536 AS keep, 2598 AS retire, 2364 AS total,
 1979::integer AS yr, '2705613838'::text AS code, 'Fusion de 2598 sur décision éditoriale. Rennes A p. 3 et le jury 2026 p. 159 ne datent pas Groupes. Deuxième édition revue et corrigée retenue selon la BnF cb34619756w.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(536, '[{"isbn":null,"notes":null,"title":"Groupes","volume":null,"authors":"Alain BOUVIER; Denis RICHARD","book_id":536,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":536,"position":1,"author_id":134},{"book_id":536,"position":2,"author_id":789}],[{"url":null,"note":null,"copies":3,"book_id":536,"checked_on":null,"location_id":1}],[["ec599a7d-1a55-4010-921b-febb4261aebf",{"Auteurs":"BOUVIER A.; RICHARD D.","Titre et tomes":"Groupes","Nombre(s) d’exemplaires":"3ex.","Éditeur (extraction OCR)":"Hermann","Transcription OCR complète":"Groupes– 3 ex. Hermann"}]]]'),
(2598, '[{"isbn":null,"notes":null,"title":"Groupes","volume":null,"authors":"Alain BOUVIER; Denis RICHARD","book_id":2598,"subject":null,"language":null,"subtitle":null,"publisher":"Hermann","edition_label":null,"publication_year":null},[{"book_id":2598,"position":1,"author_id":134},{"book_id":2598,"position":2,"author_id":789}],null,[["c5d3104c-3c80-4674-8679-d628f7a9d356",{"title":"Groupes","author":"BOUVIER A. & RICHARD D.","publisher":"Hermann"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='2e édition revue et corrigée' WHERE book_id=536 AND edition_label IS NULL;
\ir ../diagnostics/check_148_bouvier.inc
