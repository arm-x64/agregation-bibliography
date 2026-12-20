SELECT book_id,unresolved_authors,title,volume,publisher,publication_year,isbn
FROM book_record WHERE unresolved_authors IS NOT NULL ORDER BY book_id;
