CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 1020 AS keep, 883 AS retire, 2368 AS total,
 NULL::integer AS yr, NULL::text AS code, 'Fusion de 883 sur décision éditoriale. L’exemplaire du jury 2026 p. 181 est attribué à la deuxième édition de 2019. Le jury ne précise pas le millésime.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(883, '[{"isbn":null,"notes":null,"title":"Éléments d’analyse réelle","volume":null,"authors":"Jean-Étienne ROMBALDI","book_id":883,"subject":null,"language":null,"subtitle":null,"publisher":"EDP Sciences","edition_label":null,"publication_year":null},[{"book_id":883,"position":1,"author_id":810}],[{"url":null,"note":null,"copies":1,"book_id":883,"checked_on":null,"location_id":1}],[["99a8459c-12e9-4391-af62-2aa253e854fc",{"Auteurs":"ROMBALDI J.-E.","Titre et tomes":"Éléments d’analyse réelle","Nombre(s) d’exemplaires":"1ex.","Éditeur (extraction OCR)":"EDP Sciences","Transcription OCR complète":"Éléments d’analyse réelle– 1 ex. EDP Sciences"}]]]'),
(1020, '[{"isbn":"2759823393","notes":"Merged duplicate book(s): 142, 1626, 2085, 2363.","title":"Éléments d''analyse réelle","volume":null,"authors":"Jean-Étienne ROMBALDI","book_id":1020,"subject":"Analyse","language":null,"subtitle":null,"publisher":"Éditions EDP Sciences","edition_label":"2e édition","publication_year":2019},[{"book_id":1020,"position":1,"author_id":810}],null,[["328fdf83-7d86-4443-b0e0-a233bd42be54",{"year":"2019","title":"Éléments d’analyse réelle","author":"J.-E. Rombaldi","edition":"","publisher":"EDP Sciences"}],["a1f4ae53-ddb1-41c7-b195-ac092d8397c8",{"ISBN":"","year":"","title":"Éléments d''analyse réelle","author":"Rombaldi","edition":"","subject":"Analyse","publisher":""}],["a2eb389d-51dc-4da1-a316-1604e64a2084",{"ISBN":"","year":"","title":"Elements d''analyse réelle","author":"Rombaldi","subject":"","publisher":""}],["ccfbe26c-76a0-4cfe-bfcb-1c48ca1c7de5",{"ISBN":"2759823393","year":"2019","title":"Éléments d''analyse réelle","author":"Jean-Étienne Rombaldi","edition":"2e édition","subject":"","publisher":"Éditions EDP Sciences"}],["e9b1c32d-87cc-4fe7-b3fd-b3e4e785f6cb",{"year":"","title":"Éléments d''analyse réelle","author":"Jean-Etienne Rombaldi","edition":"","publisher":""}]]]');
LOCK TABLE book_record, book_availability IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR EXISTS(SELECT FROM book_availability WHERE book_id=1020)
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=883)
 IS DISTINCT FROM (SELECT snapshot->2 FROM reviewed WHERE book_id=883)
 THEN RAISE EXCEPTION 'Unexpected Rombaldi inventory'; END IF;
END $$;
-- Move the sole holding before the shared guard, which requires an empty retired inventory.
UPDATE book_availability SET book_id=1020 WHERE book_id=883;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2,0,book_id}','1020') WHERE book_id=883;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2}',(SELECT snapshot->2 FROM reviewed WHERE book_id=883)) WHERE book_id=1020;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2}','null') WHERE book_id=883;
\ir verified_print_pair.inc
\ir ../diagnostics/check_139_rombaldi.inc
