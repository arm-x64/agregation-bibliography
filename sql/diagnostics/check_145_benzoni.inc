DO $$
BEGIN
 IF NOT EXISTS(SELECT FROM book WHERE book_id=501 AND publication_year=2014 AND edition_label='2e édition')
 OR (SELECT to_jsonb(b) FROM book b WHERE book_id=965) IS DISTINCT FROM '{"isbn":null,"notes":"Merged duplicate book(s): 407, 3000.","title":"Calcul différentiel et équations différentielles","volume":null,"authors":"Sylvie BENZONI-GAVAGE","book_id":965,"subject":null,"language":null,"subtitle":null,"publisher":"Dunod","edition_label":"2e édition","publication_year":2010}'::jsonb
 OR (SELECT array_agg(import_row_id ORDER BY book_id,import_row_id) FROM book_source WHERE book_id IN (501,965))
 IS DISTINCT FROM ARRAY['19658a5c-f95a-46f3-ad9a-ff5548e74ed4','015c2fe7-5fb9-461d-b3ea-ed405682825c','59b374c4-79d0-4d43-97ae-49d1a46f84d8','d0246dc8-05cb-4b8c-835d-141cd291d62e']::uuid[]
 OR (SELECT count(*) FROM book_source WHERE book_id=501)<>1
 OR (SELECT array_agg(copies::int) FROM book_availability WHERE book_id=501) IS DISTINCT FROM ARRAY[2]
 OR EXISTS(SELECT FROM book_availability WHERE book_id=965)
 THEN RAISE EXCEPTION 'Benzoni verification failed'; END IF;
END $$;
SELECT book_id,publication_year,edition_label FROM book WHERE book_id IN (501,965);
