DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id IN (34,1114,1462,1597,314))
 OR (SELECT array_agg(retired_book_id ORDER BY retired_book_id) FROM editorial_book_merge_archive
     WHERE survivor_book_id=546 AND retired_book_id IN (34,1114,1462,1597))
     IS DISTINCT FROM ARRAY[34,1114,1462,1597]::bigint[]
 OR NOT EXISTS(SELECT FROM editorial_book_merge_archive WHERE retired_book_id=314 AND survivor_book_id=2237)
 OR NOT EXISTS(SELECT FROM book WHERE book_id=546 AND publication_year=2013 AND isbn='9782916352312')
 OR NOT EXISTS(SELECT FROM book WHERE book_id=2237 AND publication_year=2018 AND isbn='9782916352671')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=546)
     IS DISTINCT FROM ARRAY['283c89a4-e6e0-4c31-8d79-22a9e854a3c6','54b90e9a-2788-4493-b99c-97e9ef9170e8',
      '5e9b8058-9831-4fb8-b32e-e87827005cc1','6bea60cd-4554-44c2-a206-b7f3fa911b21','98ca96af-1037-4e7d-810c-2c0b5737b8ba',
      '9d6fbacc-1a1d-4100-b4f5-36324e57ef32','c81cf0b7-7331-4ea7-9e19-b277ec1cab1b','fc1b5c89-f82f-4884-af7d-0daebda019ec']::uuid[]
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=2237)
     IS DISTINCT FROM ARRAY['b1744680-0a12-4b8b-9720-29ab3b5d622a','c9ad9f5d-fc36-4421-b3f9-286036ac485b']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=546) IS DISTINCT FROM 4::bigint
 OR EXISTS(SELECT FROM book_availability WHERE book_id=2237)
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=547) IS DISTINCT FROM 3::bigint
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=548) IS DISTINCT FROM 3::bigint
 OR NOT EXISTS (SELECT FROM book_source WHERE book_id=547 AND import_row_id='98ca96af-1037-4e7d-810c-2c0b5737b8ba')
 OR (SELECT count(*) FROM book_record)<>2373
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 130_caldero_series'; END IF;
END $$;
