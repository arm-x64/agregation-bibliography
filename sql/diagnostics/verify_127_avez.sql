DO $$
BEGIN
 IF EXISTS(SELECT FROM book_record WHERE book_id IN (1482,2567,2997))
 OR (SELECT array_agg(retired_book_id ORDER BY retired_book_id) FROM editorial_book_merge_archive
     WHERE survivor_book_id=1028 AND retired_book_id IN (1482,2567,2997)) IS DISTINCT FROM ARRAY[1482,2567,2997]::bigint[]
 OR NOT EXISTS(SELECT FROM book WHERE book_id=1028 AND authors='André AVEZ' AND publisher='Masson'
               AND publication_year=1983 AND isbn='9782225790799' AND subject='Differential calculus')
 OR (SELECT array_agg(import_row_id ORDER BY import_row_id) FROM book_source WHERE book_id=1028)
  IS DISTINCT FROM ARRAY['155a7713-8df3-45ae-ba6f-b277671655af','24b00801-261a-4fed-b259-e1ca77d6000a',
   '4162ac14-fe42-452b-84f7-999c12c15ff0','4df8d3c4-b906-46db-8639-a9d4032e4abc','5f1fbf8b-b18a-4657-9ea7-d501aaa1fccf',
   '6933ee2a-b441-4dd0-bc8e-a33ebc1e7819','7a097399-c9c5-4eea-b618-72d2f1ff01b6','7e10dcfb-e759-47ba-af34-63772a87e79d',
   'd7f135b2-0354-45af-98a0-ab710482df8c','da52c9a3-b868-4322-8502-c9cbcfdb64ba']::uuid[]
 OR NOT EXISTS (SELECT FROM book_source s JOIN book b USING(book_id)
                WHERE s.import_row_id='6933ee2a-b441-4dd0-bc8e-a33ebc1e7819' AND b.book_id<>1028
                  AND b.title ILIKE '%MPSI-MP2I%' AND b.authors ILIKE '%BAGES%')
 OR (SELECT sum(copies) FROM book_availability WHERE book_id=1028) IS DISTINCT FROM 2::bigint
 OR (SELECT count(*) FROM book_record)<>2383
 OR (SELECT count(*) FROM import_row)<>3082 OR (SELECT count(*) FROM book_source)<>3211
 OR (SELECT count(*) FROM book_availability)<>564 OR EXISTS(TABLE dependency)
 THEN RAISE EXCEPTION 'Independent verification failed for 127_avez'; END IF;
END $$;
