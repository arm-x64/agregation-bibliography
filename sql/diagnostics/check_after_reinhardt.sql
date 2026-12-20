BEGIN READ ONLY;
DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2667)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2667 AND survivor_book_id=1044)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1044 AND authors='Pierre DUGAC'
  AND publication_year IS NOT DISTINCT FROM 2003 AND isbn IS NOT DISTINCT FROM '9782711753116')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1044) IS DISTINCT FROM ARRAY['07af5dae-ba02-4e76-9d53-ed92da56fa1e','87616925-12dd-493b-aac8-3c9e45cf3d79']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1044) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1044,"checked_on":null,"location_id":1}]'::jsonb
 OR (SELECT jsonb_build_array(to_jsonb(b),(SELECT jsonb_agg(to_jsonb(x) ORDER BY position) FROM book_author x WHERE x.book_id=b.book_id),(SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE h.book_id=b.book_id),(SELECT jsonb_agg(jsonb_build_array(s.import_row_id,i.raw_data) ORDER BY s.import_row_id) FROM book_source s JOIN import_row i USING(import_row_id) WHERE s.book_id=b.book_id)) FROM book b WHERE book_id=1045) IS DISTINCT FROM '[{"isbn":null,"notes":null,"title":"Modélisation à l’oral de l’agrégation de calcul scientifique","volume":null,"authors":"Laurent DUMAS","book_id":1045,"subject":null,"language":null,"subtitle":null,"publisher":"Ellipses","edition_label":null,"publication_year":null},[{"book_id":1045,"position":1,"author_id":308}],[{"url":null,"note":null,"copies":1,"book_id":1045,"checked_on":null,"location_id":1}],[["07af5dae-ba02-4e76-9d53-ed92da56fa1e",{"Auteurs":"DUGAC P.","Titre et tomes":"Histoire de l’analyse. Autour de la notion de limite et de ses voisinages Vuibert DUMAS L. . Modélisation á l’oral de l’agrégation de calcul scientifique","Nombre(s) d’exemplaires":"1ex.; 1ex.","Éditeur (extraction OCR)":"Ellipses","Transcription OCR complète":"Histoire de l’analyse. Autour de la notion de limite et de ses voisinages– 1 ex. Vuibert DUMAS L. . Modélisation á l’oral de l’agrégation de calcul scientifique– 1 ex. Ellipses"}]]]'::jsonb
 OR (SELECT count(*) FROM book_record)<>2401
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 71_dugac'; END IF;
END $$;

WITH cases(a,b) AS (VALUES (1044,2667),(683,2706),(748,2764),(759,2771),(827,2835),(836,2842),(1055,2816),(1059,2846),(716,2739),(720,2743),(902,2877),(904,2880),(1040,1494),(1051,2733),(1069,2891),(526,2593),(538,2600),(604,2517),(703,2721),(703,2440),(604,2649),(959,3066),(1042,2759),(538,1358),(666,2692),(2049,2572),(1066,2497),(1066,2876),(839,1471),(839,1017),(2994,2536),(743,2758),(762,2773),(2407,2571),(3031,2713),(2719,3091),(2720,3028),(1970,2652),(2490,2867),(509,2584),(871,2862)),
keepers AS (SELECT DISTINCT a FROM cases)
SELECT current_database(), current_setting('server_version'),
 (SELECT count(*) FROM cases JOIN editorial_book_merge_archive ON retired_book_id=b AND survivor_book_id=a) AS archived,
 (SELECT count(*) FROM cases JOIN book_record ON book_id=b) AS remaining_retired,
 (SELECT count(*) FROM keepers JOIN book_record ON book_id=a) AS survivors,
 (SELECT count(*) FROM keepers JOIN book_source ON book_id=a) AS links_kept,
 (SELECT sum(copies) FROM keepers JOIN book_availability ON book_id=a) AS copies_kept,
 (SELECT sum(copies) FROM book_availability) AS copies_catalogue,
 (SELECT count(*) FROM book_availability WHERE copies IS NULL) AS unknown_stock;
ROLLBACK;
