CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 487 AS keep, 2570 AS retire, 2367 AS total,
 1976::integer AS yr, NULL::text AS code, 'Fusion de 2570 sur décision éditoriale. Rennes A p. 2 et le jury 2026 p. 155 citent N. Bakhvalov, Méthodes numériques, MIR, sans date. Année retenue selon la notice 5058 de Biskra pour la traduction française.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(487, '[{"isbn":null,"notes":null,"title":"Méthodes numériques","volume":null,"authors":"Nikolaï BAKHVALOV","book_id":487,"subject":null,"language":null,"subtitle":null,"publisher":"MIR","edition_label":null,"publication_year":null},[{"book_id":487,"position":1,"author_id":59}],[{"url":null,"note":null,"copies":2,"book_id":487,"checked_on":null,"location_id":1}],[["ec122531-8ea6-4b14-b60c-494e6fafb9eb",{"Auteurs":"BAKHVALOV N.","Titre et tomes":"Méthodes numériques","Nombre(s) d’exemplaires":"2ex.","Éditeur (extraction OCR)":"MIR","Transcription OCR complète":"Méthodes numériques– 2 ex. MIR"}]]]'),
(2570, '[{"isbn":null,"notes":null,"title":"Méthodes numériques","volume":null,"authors":"Nikolaï BAKHVALOV","book_id":2570,"subject":null,"language":null,"subtitle":null,"publisher":"MIR","edition_label":null,"publication_year":null},[{"book_id":2570,"position":1,"author_id":59}],null,[["2fc858e1-34c9-4b97-adb4-a860638f5023",{"title":"Méthodes numériques","author":"BAKHVALOV N.","publisher":"MIR"}]]]');
\ir verified_print_pair.inc
\ir ../diagnostics/check_143_bakhvalov.inc
