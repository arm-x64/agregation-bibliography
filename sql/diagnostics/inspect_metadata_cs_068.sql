BEGIN READ ONLY;
SELECT author_id,first_name,last_name,suffix FROM authors WHERE last_name ~* 'MACKIE|ROUGEMONT|^HULL$|VIANU|MOTWANI|KENION|KROB|MORVAN' ORDER BY last_name,first_name;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (1824,1825,1837,1838,1843,1848,1854,1855,1859,1861,1862,1866) ORDER BY book_id;
ROLLBACK;
