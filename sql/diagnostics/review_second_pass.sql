-- Inspect the four reviewed pairs in the reconstructed catalog before or after merging.
-- These IDs belong to the 2,513-book restore. See data/review/second_pass/decisions.csv.
SELECT b.book_id, b.title, b.authors, b.publisher, b.edition_label, b.publication_year,
       b.isbn, b.subject, b.language, b.subtitle, b.volume,
       (SELECT count(*) FROM book_source s WHERE s.book_id = b.book_id) AS source_links,
       (SELECT sum(a.copies) FROM book_availability a WHERE a.book_id = b.book_id) AS copies,
       b.notes
FROM book b
WHERE b.book_id IN (540, 2601, 782, 2793, 1105, 1004, 1014, 1350)
ORDER BY b.book_id;
