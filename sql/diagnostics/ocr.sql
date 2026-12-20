SELECT book_id,c.source_filename,c.source_row_number,b.unresolved_authors,b.title,b.publisher
FROM book_record b JOIN book_source USING(book_id) JOIN import_book_candidate c USING(import_row_id)
WHERE b.unresolved_authors IS NOT NULL ORDER BY book_id;
SELECT b.book_id,b.title,b.authors,b.publisher,a.copies,c.source_row_number
FROM book b JOIN book_source USING(book_id) JOIN import_book_candidate c USING(import_row_id)
LEFT JOIN book_availability a USING(book_id)
WHERE c.source_filename LIKE 'agreg.org%' AND (b.book_id IN (SELECT book_id FROM book_record WHERE unresolved_authors IS NOT NULL)
OR b.book_id BETWEEN 1030 AND 1088 OR b.title ~* 'Fourier series|Dym|modern computer|analyse complexe et applications|Analyse 1$|Théorie des groupes|truss|wilf|algebre, arithm|Générating|Generating|probabilités$')
ORDER BY c.source_row_number;
