SELECT a.book_id,b.book_id,a.title,a.authors,a.publisher,b.publisher,a.publication_year,a.edition_label,b.edition_label,a.isbn,b.isbn,
 (SELECT count(*) FROM book_source WHERE book_id=a.book_id) AS citations_a,
 (SELECT count(*) FROM book_source WHERE book_id=b.book_id) AS citations_b
FROM book a JOIN book b ON lower(btrim(a.title))=lower(btrim(b.title))
 AND a.authors=b.authors AND a.publication_year=b.publication_year
 AND a.volume IS NOT DISTINCT FROM b.volume AND a.book_id<b.book_id
WHERE a.authors IS NOT NULL AND btrim(a.authors)<>'' AND ((a.isbn IS NULL) <> (b.isbn IS NULL))
ORDER BY (a.edition_label=b.edition_label) DESC NULLS LAST, (a.publisher=b.publisher) DESC NULLS LAST, a.book_id
LIMIT 20;
