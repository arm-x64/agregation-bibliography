\ir check_155_childs.inc
DO $$
BEGIN
 IF (SELECT array_agg(publication_year::int ORDER BY book_id) FROM book WHERE book_id IN (575,2620))
 IS DISTINCT FROM ARRAY[2009,1995] THEN RAISE EXCEPTION 'Unexpected Childs dates'; END IF;
END $$;
