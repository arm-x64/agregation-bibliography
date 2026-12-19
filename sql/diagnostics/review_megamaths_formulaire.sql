-- Check the split MégaMaths citation and potential catalog matches.
SELECT c.source_row_number, c.author_raw, c.title_raw, c.publication_year_raw,
       c.processing_status, s.book_id, r.processing_notes
FROM import_book_candidate c JOIN import_row r USING (import_row_id)
LEFT JOIN book_source s USING (import_row_id)
WHERE c.source_filename = 'sites.google.com__view__newmegamaths__agregation.csv'
  AND c.source_row_number BETWEEN 116 AND 117
ORDER BY c.source_row_number;

SELECT b.*, (SELECT count(*) FROM book_source s WHERE s.book_id = b.book_id) AS links
FROM book b
WHERE title ILIKE '%formulaire%'
   OR (authors ILIKE '%rombaldi%' AND authors ILIKE '%rodot%')
   OR regexp_replace(isbn, '[^0-9X]', '', 'g') ~ '^(978)?(280734142|280733988)[0-9X]$'
ORDER BY b.book_id;
