DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id IN (35,1115,1598,2235))
 OR (SELECT array_agg(retired_book_id ORDER BY retired_book_id) FROM editorial_book_merge_archive
     WHERE survivor_book_id=548 AND retired_book_id IN (35,1115,1598,2235))
     IS DISTINCT FROM ARRAY[35,1115,1598,2235]::bigint[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=548 AND publisher='Calvage & Mounet'
               AND publication_year=2015 AND isbn='9782916352435' AND subject='Algèbre et Géométrie')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=548)
  IS DISTINCT FROM ARRAY['10769a03-0df2-44a1-aef8-ce33d518f559','62d9699a-9815-40d8-a934-fefc9e18c8d6',
  '9ad6bbc1-5e41-4073-b8c5-e1377d46885a','bc9ba1ed-1ab6-4978-8626-ca77a528c2f7','ca51460c-8512-45ee-bf57-49356a5479a8']::uuid[]
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=548) IS DISTINCT FROM 3::bigint
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=547) IS DISTINCT FROM 3::bigint
 OR NOT EXISTS (SELECT FROM book_source WHERE book_id=547 AND import_row_id='98ca96af-1037-4e7d-810c-2c0b5737b8ba')
 OR (SELECT count(*) FROM book_record)<>2378
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 129_caldero_tome2'; END IF;
END $$;
