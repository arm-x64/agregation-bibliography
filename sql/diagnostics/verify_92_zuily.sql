DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id=3066)
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=3066 AND survivor_book_id=959)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=959 AND authors='Claude ZUILY'
  AND publication_year IS NOT DISTINCT FROM 2002 AND isbn IS NOT DISTINCT FROM '9782100057351')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=959) IS DISTINCT FROM ARRAY['000abb62-8dfa-41f9-b01d-f931c7708ed9','094b5e35-d3cf-4f27-92f3-2221bf4f7e03','46091d7d-aa74-430b-9849-b9eb447c9f06','afce2bc5-b6fc-42bc-960b-c4bf82e4e415']::uuid[]
 OR (SELECT jsonb_agg(to_jsonb(h) ORDER BY location_id) FROM book_availability h WHERE book_id=959) IS DISTINCT FROM '[{"url":null,"note":null,"copies":2,"book_id":959,"checked_on":null,"location_id":1}]'::jsonb
 
 OR (SELECT count(*) FROM book_record)<>2420
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 92_zuily'; END IF;
END $$;
