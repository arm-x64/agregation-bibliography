SELECT author_id,first_name,last_name,suffix FROM authors WHERE lower(last_name) ~ 'delaun|darrac|thomas|rombaldi' ORDER BY last_name,first_name;
SELECT count(*) AS author_count, (SELECT count(*) FROM book_author) AS credit_count FROM authors;
SELECT book_id,title,authors,publisher,publication_year,edition_label,isbn FROM book WHERE book_id IN (659,897,3059,1647,1688,1694,1695,1712,1714,1718,1686,1715) ORDER BY book_id;
SELECT book_id,title,isbn FROM book_record WHERE regexp_replace(coalesce(isbn,''),'[^0-9Xx]','','g') ~ '^(978)?(280730628|280730627|280733289|280733287|280733288|234005412|284225030|291635203|280733291|280733220)[0-9Xx]$';
