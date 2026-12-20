DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=1017)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=1017 AND survivor_book_id=839)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=839 AND authors='Daniel PERRIN'
  AND publication_year IS NOT DISTINCT FROM 1996 AND isbn IS NOT DISTINCT FROM '9782729855529')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=839) IS DISTINCT FROM ARRAY['09c5f3b4-864b-4797-a159-86763797bd0d','1fa40107-c181-45f0-924d-b7ebf0ffc267','2733646f-0a01-4543-a0ac-b6a31b892491','2af66f0d-329a-4999-ac56-b187d6d094ea','338ba519-679d-4ea7-8f7f-a23282b423f4','33dd8314-be6e-4e69-82b4-999125c01c60','38db363d-c77d-48ac-bafc-b3675915ce51','420e84ae-1b45-4a31-a631-bd23c2f39e0c','45de7fd8-52f2-4361-95d7-9ebaad6f27ec','6aeabdba-a288-4db2-b556-2e5b6db64ee3','6e383e8e-1d5e-4ae3-8caa-59f6c3300a25','8613c325-7115-4d13-bcbc-ce4c15fd9635','89e85b7f-f841-4bc6-85be-00d57fd94278','a7f6bd2f-512c-4137-81b7-47af6fba099e','b1c9d8bf-f08d-4c21-a94b-6f65f57e2c40','b8ef0e73-5fd6-46cd-b68a-840a9646861a','d2d2ce77-094c-4d2c-a11a-6c5a4c6028ea','de1db04a-2793-4d95-b301-2df0d373b51c','ea5d695c-fb8e-4f28-ae6e-937bce8e5601','fdace645-b5db-456c-ac01-1f74ac63e1a1']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=839) IS DISTINCT FROM '[{"url":null,"note":null,"copies":3,"book_id":839,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2412
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 100_perrin'; END IF;
END $$;
