DO $$
BEGIN
 IF EXISTS(TABLE inventory_before EXCEPT ALL TABLE book_availability)
 OR EXISTS(TABLE book_availability EXCEPT ALL TABLE inventory_before)
 OR EXISTS(TABLE links_before EXCEPT ALL TABLE book_source)
 OR EXISTS(TABLE book_source EXCEPT ALL TABLE links_before)
 THEN RAISE EXCEPTION 'Unexpected inventory or source change'; END IF;
END $$;
SELECT (SELECT count(*) FROM book_record) AS books,
 (SELECT count(*) FROM book_source) AS links,
 (SELECT count(*) FROM book_availability) AS holdings;
COMMIT;
