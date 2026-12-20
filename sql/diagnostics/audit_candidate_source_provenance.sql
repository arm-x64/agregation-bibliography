WITH keys AS (
 SELECT b.*, regexp_replace(lower(title),'[^[:alnum:]]','','g') AS k,
 regexp_replace(replace(lower(coalesce(publisher,'')),'éditions',''),'[^[:alnum:]]','','g') AS pub
 FROM book b
), candidates AS (
 SELECT a.book_id AS a,b.book_id AS b,a.title
 FROM keys a JOIN keys b ON a.book_id<b.book_id AND a.k=b.k AND a.authors=b.authors AND a.pub=b.pub
 AND a.volume IS NOT DISTINCT FROM b.volume
 WHERE a.pub<>'' AND a.authors IS NOT NULL AND a.k<>''
 AND (a.publication_year=b.publication_year OR a.publication_year IS NULL OR b.publication_year IS NULL)
 AND (a.edition_label=b.edition_label OR a.edition_label IS NULL OR b.edition_label IS NULL)
 AND (a.isbn IS NULL OR b.isbn IS NULL)
), evidence AS (
 SELECT c.a,c.b,c.title,s.book_id,r.import_row_id,i.source_filename,r.source_row_number,
   coalesce(nullif(r.raw_data->>'year',''),nullif(r.raw_data->>'Année','')) AS raw_year,
   coalesce(nullif(r.raw_data->>'edition',''),nullif(r.raw_data->>'Édition','')) AS raw_edition,
   regexp_replace(upper(coalesce(nullif(r.raw_data->>'ISBN',''),r.raw_data->>'isbn','')),'[^0-9X]','','g') AS raw_isbn
 FROM candidates c JOIN book_source s ON s.book_id IN (c.a,c.b)
 JOIN import_row r USING(import_row_id) JOIN import_batch i USING(batch_id)
)
SELECT a.a,a.b,a.title,a.source_filename AS source_a,b.source_filename AS source_b,
 a.raw_year,b.raw_year,a.raw_edition,b.raw_edition,a.raw_isbn,b.raw_isbn
FROM evidence a JOIN evidence b USING(a,b) WHERE a.book_id=a.a AND b.book_id=b.b
 AND (a.import_row_id=b.import_row_id OR a.source_filename=b.source_filename
      OR (a.raw_year=b.raw_year AND a.raw_year IS NOT NULL)
      OR (a.raw_edition=b.raw_edition AND a.raw_edition IS NOT NULL)
      OR (a.raw_isbn=b.raw_isbn AND a.raw_isbn<>'')
      OR (a.raw_isbn~'^[0-9]{9}[0-9X]$' AND b.raw_isbn~'^978[0-9]{10}$' AND '978'||left(a.raw_isbn,9)=left(b.raw_isbn,12))
      OR (b.raw_isbn~'^[0-9]{9}[0-9X]$' AND a.raw_isbn~'^978[0-9]{10}$' AND '978'||left(b.raw_isbn,9)=left(a.raw_isbn,12)))
ORDER BY a.a,a.b,a.source_row_number,b.source_row_number;
