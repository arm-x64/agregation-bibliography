BEGIN READ ONLY;
SELECT count(*) AS books,
       count(*) FILTER (WHERE nullif(btrim(b.isbn),'') IS NULL) AS missing_isbn,
       count(*) FILTER (WHERE b.publication_year IS NULL) AS missing_year,
       count(*) FILTER (WHERE nullif(btrim(b.edition_label),'') IS NULL) AS unspecified_edition,
       count(*) FILTER (WHERE nullif(btrim(b.publisher),'') IS NULL) AS missing_publisher,
       count(*) FILTER (WHERE nullif(btrim(authors),'') IS NULL) AS missing_author,
       count(*) FILTER (WHERE additional_authors) AS partial_author_list,
       count(*) FILTER (WHERE nullif(btrim(unresolved_authors),'') IS NOT NULL) AS unresolved_author
FROM book b JOIN book_record r USING(book_id);
-- Normalize only separators for checksum assessment; do not modify stored values.
WITH normalized AS (
 SELECT book_id, title, isbn, upper(regexp_replace(isbn,'[[:space:]-]','','g')) AS code
 FROM book b WHERE nullif(btrim(b.isbn),'') IS NOT NULL
), classified AS (
 SELECT *, CASE
   WHEN code ~ '^[0-9]{13}$' THEN
     (SELECT sum(substr(code,i,1)::int * CASE WHEN i%2=1 THEN 1 ELSE 3 END)
      FROM generate_series(1,13) AS t(i))%10=0 AND left(code,3) IN ('978','979')
   WHEN code ~ '^[0-9]{9}[0-9X]$' THEN
     (SELECT sum((CASE WHEN substr(code,i,1)='X' THEN 10 ELSE substr(code,i,1)::int END)*(11-i))
      FROM generate_series(1,10) AS t(i))%11=0
   ELSE false END AS valid_isbn
 FROM normalized
)
SELECT book_id,title,isbn,code FROM classified WHERE NOT valid_isbn ORDER BY book_id;
-- Export all current references and preserved raw citations for review, not for automatic updating.
SELECT jsonb_build_object('book_id',b.book_id,'title',b.title,'subtitle',b.subtitle,
 'authors',b.authors,'publisher',b.publisher,'year',b.publication_year,'edition',b.edition_label,
 'volume',b.volume,'isbn',b.isbn,
 'unresolved_authors',r.unresolved_authors,'additional_authors',r.additional_authors,
 'sources',coalesce((SELECT jsonb_agg(i.raw_data ORDER BY bs.import_row_id)
 FROM book_source bs JOIN import_row i USING(import_row_id) WHERE bs.book_id=b.book_id),'[]'::jsonb)) AS evidence
FROM book b JOIN book_record r USING(book_id) ORDER BY b.book_id;
ROLLBACK;
