-- Laura Gay row 2 and possible matches, including ISBN-10 with the same stem.
SELECT c.source_row_number, c.author_raw, c.subject_raw, c.processing_status,
       s.book_id, r.processing_notes
FROM import_book_candidate c JOIN import_row r USING (import_row_id)
LEFT JOIN book_source s USING (import_row_id)
WHERE c.source_filename = 'sites.google.com__site__lauragaymath__agregation__bibliographie.csv'
  AND c.source_row_number = 2;

SELECT book_id, title, subtitle, authors, publisher, publication_year, isbn, subject
FROM book
WHERE regexp_replace(upper(isbn), '[^0-9X]', '', 'g') ~ '^(978)?272981480[0-9X]$'
   OR authors ~* 'fak[iy]r|sabah'
   OR concat_ws(' ',title,subtitle) ~* 'alg[eè]bre.*th[eé]orie des nombres|cryptograph.*primalit'
ORDER BY book_id;
