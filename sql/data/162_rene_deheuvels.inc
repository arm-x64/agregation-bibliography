CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 602 AS keep, 2646 AS retire, 2353 AS total,
 1981::integer AS yr, NULL::text AS code, 'Fusion de 2646 sous la troisième édition PUF de 1981 sur décision éditoriale. Rennes D p. 1 (initiale P.) et le jury 2026 p. 163 citent le livre sans date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(602, '[{"isbn":null,"notes":null,"title":"Formes quadratiques et groupes classiques","volume":null,"authors":"René DEHEUVELS","book_id":602,"subject":null,"language":null,"subtitle":null,"publisher":"PUF","edition_label":null,"publication_year":null},[{"book_id":602,"position":1,"author_id":262}],[{"url":null,"note":null,"copies":3,"book_id":602,"checked_on":null,"location_id":1}],[["e2bf481d-5cd3-4f31-b074-430228dab234",{"Auteurs":"DEHEUVELS R.","Titre et tomes":"Formes quadratiques et groupes classiques","Nombre(s) d’exemplaires":"3ex.","Éditeur (extraction OCR)":"PUF","Transcription OCR complète":"Formes quadratiques et groupes classiques– 3 ex. PUF"}]]]'),
(2646, '[{"isbn":null,"notes":null,"title":"Formes quadratiques et groupes classiques","volume":null,"authors":"René DEHEUVELS","book_id":2646,"subject":null,"language":null,"subtitle":null,"publisher":"PUF","edition_label":null,"publication_year":null},[{"book_id":2646,"position":1,"author_id":262}],null,[["d9248a00-c5b3-4b46-a706-0f4c4f0ec939",{"title":"Formes quadratiques et groupes classiques","author":"DEHEUVELS P.","publisher":"PUF"}]]]');
\ir verified_print_pair.inc
UPDATE book_record SET edition_label='3e édition' WHERE book_id=602 AND edition_label IS NULL;
\ir ../diagnostics/check_162_rene_deheuvels.inc
