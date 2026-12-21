CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 563 AS keep, 2615 AS retire, 2359 AS total,
 1996::integer AS yr, NULL::text AS code, 'Fusion de 2615 sous la parution Prentice Hall de 1996 sur décision éditoriale. Ni Rennes A p. 4 ni le jury 2026 p. 161 ne précisent la date.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(563, '[{"isbn":null,"notes":null,"title":"Digital image processing","volume":null,"authors":"Kenneth R. CASTLEMAN","book_id":563,"subject":null,"language":null,"subtitle":null,"publisher":"Prentice Hall","edition_label":null,"publication_year":null},[{"book_id":563,"position":1,"author_id":170}],[{"url":null,"note":null,"copies":1,"book_id":563,"checked_on":null,"location_id":1}],[["a141b788-34f4-45c5-b140-4345c578eb55",{"Auteurs":"CASTLEMAN K.R.","Titre et tomes":"Digital image processing","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"Prentice Hall","Transcription OCR complète":"Digital image processing– 1 ex. Prentice Hall"}]]]'),
(2615, '[{"isbn":null,"notes":null,"title":"Digital Image Processing","volume":null,"authors":"Kenneth R. CASTLEMAN","book_id":2615,"subject":null,"language":null,"subtitle":null,"publisher":"Prentice Hall","edition_label":null,"publication_year":null},[{"book_id":2615,"position":1,"author_id":170}],null,[["0b4aab57-8b0b-474e-8c05-3d017df5b65b",{"title":"Digital Image Processing","author":"CASTELMAN K.R.","publisher":"Prentice Hall"}]]]');
\ir verified_print_pair.inc
\ir ../diagnostics/check_154_castleman.inc
