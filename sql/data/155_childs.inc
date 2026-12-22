LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_155_childs.inc
-- Editorial assignment only. Neither original citation specifies a year.
DO $$
DECLARE n integer;
BEGIN
 UPDATE book_record SET publication_year=CASE book_id WHEN 575 THEN 2009 ELSE 1995 END
 WHERE book_id IN (575,2620) AND publication_year IS NULL;
 GET DIAGNOSTICS n = ROW_COUNT;
 IF n<>2
 THEN RAISE EXCEPTION 'Missing Childs records'; END IF;
END $$;
\ir ../diagnostics/years_155_childs.inc
