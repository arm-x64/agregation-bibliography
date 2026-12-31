LOCK TABLE book_record, book_author, book_source, book_availability, import_row, dependency, authors IN SHARE ROW EXCLUSIVE MODE;
\ir ../diagnostics/check_158_cottrell.inc
-- Editorial assignment only. Neither original citation specifies a year.
DO $$
DECLARE n integer;
BEGIN
 UPDATE book_record SET publication_year=CASE book_id WHEN 591 THEN 2016 ELSE 2005 END
 WHERE book_id IN (591,2633) AND publication_year IS NULL;
 GET DIAGNOSTICS n = ROW_COUNT;
 IF n<>2
 THEN RAISE EXCEPTION 'Missing Cottrell records'; END IF;
END $$;
\ir ../diagnostics/years_158_cottrell.inc
