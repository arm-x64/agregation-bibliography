DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=2876)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=2876 AND survivor_book_id=1066)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1066 AND authors='Pierre SAMUEL'
  AND publication_year IS NOT DISTINCT FROM 1986 AND isbn IS NOT DISTINCT FROM '9782130393672')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1066) IS DISTINCT FROM ARRAY['08392191-013c-49f8-bd1f-d2ba745ec4da','144ed9db-8f9b-49e3-b92d-105bf742e5fd','39b2fc7d-1e9b-4bfb-ae2c-17c20ed0475e','49057548-f172-4216-8a0d-07e79c92986b','67dab90c-f76c-4332-8ea7-86330a34aab2','8baafda4-e09c-4e35-972f-fcccc94f1a8e','d77ffe94-9f91-41bb-8ae3-cd44c89c888b']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=1066) IS DISTINCT FROM '[{"url":null,"note":null,"copies":1,"book_id":1066,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2414
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 98_samuel'; END IF;
END $$;
