\ir check_158_cottrell.inc
DO $$
BEGIN
 IF (SELECT array_agg(publication_year::int ORDER BY book_id) FROM book WHERE book_id IN (591,2633))
 IS DISTINCT FROM ARRAY[2016,2005] THEN RAISE EXCEPTION 'Unexpected Cottrell dates'; END IF;
END $$;
