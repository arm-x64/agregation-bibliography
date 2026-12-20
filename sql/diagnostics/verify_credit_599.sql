DO $$
BEGIN
 IF NOT EXISTS (
   SELECT 1 FROM book b JOIN book_record r USING(book_id)
   WHERE b.book_id=599 AND b.title='Formes quadratiques et géométrie : Une introduction, et un peu plus'
   AND b.authors='Alain DEBREIL; Jean-Denis EIDEN; Rached MNEIMNÉ; Tuong-Huy NGUYEN'
   AND r.unresolved_authors IS NULL AND NOT r.additional_authors
 ) OR (SELECT array_agg(position ORDER BY position) FROM book_author WHERE book_id=599)
      IS DISTINCT FROM ARRAY[1,2,3,4]
 THEN RAISE EXCEPTION 'Book 599 does not have the four reviewed credits in order'; END IF;
END $$;
SELECT book_id,title,authors FROM book WHERE book_id=599;
