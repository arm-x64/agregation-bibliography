-- One record per book, with distinct source spellings as corroboration.
SELECT b.book_id, b.authors, b.title, b.volume, b.publisher, b.publication_year,
       b.edition_label, b.isbn, b.subtitle,
       string_agg(DISTINCT c.author_raw, ' | ' ORDER BY c.author_raw) AS spellings
FROM book b LEFT JOIN book_source s USING (book_id)
LEFT JOIN import_book_candidate c USING (import_row_id)
GROUP BY b.book_id,b.authors,b.title,b.volume,b.publisher,b.publication_year,b.edition_label,b.isbn,b.subtitle ORDER BY b.book_id;
