-- review_duplicate_book_details.sql
-- Side-by-side details of books sharing a normalised title, with the
-- number of source rows and dependencies attached to each.
-- Review only: no records are modified or merged.

SELECT
    lower(btrim(b.title)) AS normalized_title,
    b.book_id,
    b.title,
    b.authors,
    b.publisher,
    b.edition_label,
    b.publication_year,
    b.isbn,
    (SELECT COUNT(*) FROM import_row r WHERE r.import_row_id IN (
        SELECT s.import_row_id FROM book_source s WHERE s.book_id = b.book_id))
        AS source_rows,
    (SELECT COUNT(*) FROM dependency d
      WHERE d.book_id = b.book_id OR d.prerequisite_id = b.book_id)
        AS dependencies
FROM book b
WHERE lower(btrim(b.title)) IN (
    SELECT lower(btrim(title))
    FROM book
    GROUP BY lower(btrim(title))
    HAVING COUNT(*) > 1
)
ORDER BY normalized_title, b.book_id;
