BEGIN READ ONLY;
SELECT author_id,first_name,last_name,suffix FROM authors WHERE last_name ~* 'OORSCHOT|VANSTONE|MANSUY|^VIE$|CONCHON|COURANT|FALCO|DOWEK|FILLI|GONNORD|LEISERSON|RIVEST|STEIN|PETAZZONI|^PETIT$|PUECH|^WEIL$|COMON|KENION|HANCART' ORDER BY last_name,first_name;
SELECT b.book_id,b.title,b.authors,b.publisher,b.publication_year,b.edition_label,b.isbn FROM book b WHERE b.book_id BETWEEN 1810 AND 1829 ORDER BY book_id;
ROLLBACK;
