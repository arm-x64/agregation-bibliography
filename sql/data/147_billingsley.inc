CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT 2220 AS keep, 519 AS retire, 2365 AS total,
 NULL::integer AS yr, NULL::text AS code, 'Fusion de 519 sur décision éditoriale. Les deux exemplaires du jury 2026 p. 158 sont attribués à la troisième édition de 1995. Le jury ne précise pas le millésime.' AS reason;
CREATE TEMP TABLE reviewed(book_id bigint PRIMARY KEY,snapshot jsonb NOT NULL) ON COMMIT DROP;
INSERT INTO reviewed VALUES
(519, '[{"isbn":null,"notes":null,"title":"Probability and measure","volume":null,"authors":"Patrick BILLINGSLEY","book_id":519,"subject":null,"language":null,"subtitle":null,"publisher":"Wiley","edition_label":null,"publication_year":null},[{"book_id":519,"position":1,"author_id":108}],[{"url":null,"note":null,"copies":2,"book_id":519,"checked_on":null,"location_id":1}],[["604eb2b8-fd20-482b-abe5-a499bf1fde38",{"Auteurs":"BILLINGSLEY P.","Titre et tomes":"Probability and measure","Nombre(s) d’exemplaires":"2ex.","Éditeur (extraction OCR)":"Wiley","Transcription OCR complète":"Probability and measure– 2 ex. Wiley"}]]]'),
(2220, '[{"isbn":null,"notes":"The standard third edition is catalogued as 1995; the supplied 2008 may refer to a reprint.\nMerged duplicate book(s): 1157, 1409, 3175.","title":"Probability and Measure","volume":null,"authors":"Patrick BILLINGSLEY","book_id":2220,"subject":"Probability; measure theory; weak convergence","language":null,"subtitle":null,"publisher":"Wiley","edition_label":"3rd edition","publication_year":1995},[{"book_id":2220,"position":1,"author_id":108}],null,[["124afb42-967f-4bb8-ab3f-c4c9518798f1",{"ISBN":"","year":"1995","notes":"The standard third edition is catalogued as 1995; the supplied 2008 may refer to a reprint.","title":"Probability and Measure","author":"Patrick Billingsley","source":"https://perso.lpsm.paris/~ozindy/Agregation_optionA_2017.html","edition":"3rd edition","subject":"Probability; measure theory; weak convergence","publisher":"Wiley"}],["1d921a81-b38f-4a67-b413-ff069d3e64fc",{"ISBN":"","year":"","title":"Probability and Measure","author":"Billingsley","edition":"","subject":"Probability; Measure theory","publisher":""}],["56f5fa2b-9de5-4a84-85fb-1879db80e29c",{"ISBN":"","year":"","title":"Probability and Measure","author":"Patrick Billingsley","edition":"","subject":"Probabilités","publisher":""}],["7eed72b5-0027-4127-893d-285ee898b2c0",{"year":"","title":"Probability and Measure","author":"Billingsley, Patrick","edition":"","publisher":""}]]]'),
(3001, '[{"isbn":null,"notes":null,"title":"Probability and measure","volume":null,"authors":"Patrick BILLINGSLEY","book_id":3001,"subject":null,"language":null,"subtitle":null,"publisher":"Wiley","edition_label":"Anniversary edition","publication_year":2012},[{"book_id":3001,"position":1,"author_id":108}],null,[["b9d56e37-78f9-4d88-8d3d-3586016d508f",{"year":"2012","title":"Probability and measure","author":"P. Billingsley","edition":"Anniversary edition","publisher":"Wiley"}]]]');
LOCK TABLE book_record, book_availability IN SHARE ROW EXCLUSIVE MODE;
DO $$
BEGIN
 IF current_database()<>'zuily_merge_test' OR current_setting('server_version_num')::int/10000<>17
 OR EXISTS(SELECT FROM book_availability WHERE book_id=2220)
 OR (SELECT jsonb_agg(to_jsonb(h)) FROM book_availability h WHERE book_id=519)
 IS DISTINCT FROM (SELECT snapshot->2 FROM reviewed WHERE book_id=519)
 THEN RAISE EXCEPTION 'Unexpected Billingsley inventory'; END IF;
END $$;
-- Move the sole holding before the shared guard, which requires an empty retired inventory.
UPDATE book_availability SET book_id=2220 WHERE book_id=519;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2,0,book_id}','2220') WHERE book_id=519;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2}',(SELECT snapshot->2 FROM reviewed WHERE book_id=519)) WHERE book_id=2220;
UPDATE reviewed SET snapshot=jsonb_set(snapshot,'{2}','null') WHERE book_id=519;
\ir verified_print_pair.inc
\ir ../diagnostics/check_147_billingsley.inc
