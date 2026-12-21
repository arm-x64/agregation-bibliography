CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 1603 AS keep, 517 AS retire, 2366 AS total,
 NULL::integer AS yr, NULL::text AS code, 'Fusion de 517 sur décision éditoriale. L’exemplaire du jury 2026 p. 157 est attribué à la troisième édition de 2004. Le jury ne précise pas le millésime.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(517, '[{"isbn":null,"notes":null,"title":"Mathématiques pour le CAPES et l’agrégation interne","volume":null,"authors":"Jean DE BIASI","book_id":517,"subject":null,"language":null,"subtitle":null,"publisher":"Ellipses","edition_label":null,"publication_year":null},[{"book_id":517,"position":1,"author_id":251}],[{"url":null,"note":null,"copies":1,"book_id":517,"checked_on":null,"location_id":1}],[["154d875c-b11b-49a9-912e-5f7273cbaae6",{"Auteurs":"BIASI J.","Titre et tomes":"Mathématiques pour le CAPES et l’agrégation interne","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"Ellipses","Transcription OCR complète":"Mathématiques pour le CAPES et l’agrégation interne– 1 ex. Ellipses"}]]]'),
(1603, '[{"isbn":null,"notes":null,"title":"Mathématiques pour le CAPES et l’agrégation interne","volume":null,"authors":"Jean DE BIASI","book_id":1603,"subject":null,"language":null,"subtitle":null,"publisher":"Ellipses","edition_label":null,"publication_year":2004},[{"book_id":1603,"position":1,"author_id":251}],null,[["6260fc0f-d7e3-4f8b-982c-472b4aa852a1",{"year":"2004","title":"Mathématiques pour le CAPES et l’agrégation interne","author":"J. de Biasi","edition":"","publisher":"Ellipses"}]]]'),
(2410, '[{"isbn":null,"notes":"Merged duplicate book(s): 1156.","title":"Mathématiques pour le CAPES et l''agrégation interne","volume":null,"authors":"Jean DE BIASI","book_id":2410,"subject":"Agrégation preparation","language":null,"subtitle":null,"publisher":"Ellipses","edition_label":"2e édition","publication_year":1998},[{"book_id":2410,"position":1,"author_id":251}],null,[["17015115-cca0-4c36-8721-623a3a84f971",{"ISBN":"","year":"","title":"Mathématiques pour le CAPES et l''Agrégation interne","author":"Biasi, Jean de","edition":"","subject":"Agrégation preparation","publisher":""}],["5ccf2a82-84e1-47bb-94a1-cab600e4f29b",{"year":"1998","title":"Mathématiques pour le CAPES et l''agrégation interne","author":"J. de Biasi","edition":"2e édition","publisher":"Ellipses"}]]]');
LOCK TABLE book_record, book_availability IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR EXISTS(SELECT FROM book_availability WHERE book_id=1603)
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=517)
 IS DISTINCT FROM (SELECT snapshot->2 FROM reviewed WHERE book_id=517)
 THEN RAISE EXCEPTION 'Unexpected De Biasi inventory'; END IF;
END $$;
-- Move the sole holding before the shared guard, which requires an empty retired inventory.
UPDATE book_availability SET book_id=1603 WHERE book_id=517;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2,0,book_id}','1603') WHERE book_id=517;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2}',(SELECT snapshot->2 FROM reviewed WHERE book_id=517)) WHERE book_id=1603;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2}','null') WHERE book_id=517;
\ir verified_print_pair.inc
\ir ../diagnostics/check_146_de_biasi.inc
