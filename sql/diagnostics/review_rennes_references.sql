-- Inspect Le Barbenchon references and potential catalog entries.
SELECT c.source_row_number AS row_number, c.author_raw, c.title_raw,
       c.processing_status, s.book_id, b.title, r.processing_notes
FROM import_book_candidate c JOIN import_row r USING (import_row_id)
LEFT JOIN book_source s USING (import_row_id)
LEFT JOIN book b USING (book_id)
WHERE c.source_filename = 'perso.ens-rennes.fr__pierre.le-barbenchon__ref.csv'
  AND c.source_row_number BETWEEN 21 AND 23
ORDER BY c.source_row_number;

SELECT b.book_id, b.title, b.authors, b.publisher, b.publication_year, b.edition_label, b.isbn,
       (SELECT count(*) FROM book_source s WHERE s.book_id = b.book_id) AS links
FROM book b
WHERE b.authors ~* 'carton|cormen|lassaigne|rougemont'
   OR b.title ~* 'langages formels|logique et fondements|^algorithmique($|[ ,:.])'
ORDER BY b.book_id;
