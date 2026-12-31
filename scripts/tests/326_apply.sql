-- Compare complete old rows even while the additions are present.
\set ON_ERROR_STOP on
CREATE TEMP TABLE old_records AS TABLE public.book_record;
CREATE TEMP TABLE old_books AS TABLE public.book;
CREATE TEMP TABLE old_authors AS TABLE public.authors;
CREATE TEMP TABLE old_links AS TABLE public.book_author;
CREATE TEMP TABLE old_batches AS TABLE public.import_batch;
CREATE TEMP TABLE old_rows AS TABLE public.import_row;
CREATE TEMP TABLE old_sources AS TABLE public.book_source;
\ir ../../sql/data/326_candidates.sql

DO $$
BEGIN
 IF EXISTS (TABLE old_records EXCEPT ALL TABLE public.book_record)
 OR EXISTS (TABLE old_books EXCEPT ALL TABLE public.book)
 OR EXISTS (TABLE old_authors EXCEPT ALL TABLE public.authors)
 OR EXISTS (TABLE old_links EXCEPT ALL TABLE public.book_author)
 OR EXISTS (TABLE old_batches EXCEPT ALL TABLE public.import_batch)
 OR EXISTS (TABLE old_rows EXCEPT ALL TABLE public.import_row)
 OR EXISTS (TABLE old_sources EXCEPT ALL TABLE public.book_source)
 THEN RAISE EXCEPTION 'Existing catalogue or provenance changed'; END IF;

 IF (SELECT count(*) FROM public.import_batch) <> 44 OR EXISTS (
   VALUES
    (3205,2,'Z51','9780980232776','Gilbert STRANG','5e édition',2016),
    (3206,3,'Z52','9780321982384','David C. LAY; Steven R. LAY; Judi J. MCDONALD','5e édition',2016),
    (3207,4,'Z55','9780470458310','William E. BOYCE; Richard C. DIPRIMA','10e édition',2012),
    (3208,5,'Z57','9780321977069','R. Kent NAGLE; Edward B. SAFF; Arthur David SNIDER','9e édition',2017),
    (3209,7,'L2','9780486676203','Stanley J. FARLOW','Réédition de Wiley, 1982',1993),
    (3210,8,'L3','9780470054567','Walter A. STRAUSS','2e édition',2008)
   EXCEPT
   SELECT book_id,source_row_number,raw_data->>'repere',isbn,authors,edition_label,publication_year
   FROM public.book JOIN public.book_source USING(book_id)
   JOIN public.import_row USING(import_row_id) JOIN public.import_batch USING(batch_id)
   WHERE source_filename='ouvrages-candidats-325.csv' AND batch_status='IMPORTED'
     AND processing_status='IMPORTED' AND raw_data->>'confiance_oeuvre'='Forte'
     AND title=raw_data->>'titre_candidat' AND publisher=raw_data->>'editeur'
     AND language='en' AND subject=raw_data->>'domaine' AND isbn=raw_data->>'isbn_13'
 )
 OR EXISTS (SELECT FROM public.book WHERE isbn IN
            ('9781118434413','9781111827069','9780817643935','9780821868898'))
 OR NOT EXISTS (SELECT FROM public.book_book_id_seq WHERE last_value=3210 AND is_called)
 OR NOT EXISTS (SELECT FROM public.authors_author_id_seq WHERE last_value=1243 AND is_called)
 THEN RAISE EXCEPTION 'Incorrect editions, ordered authors, source selection or sequences'; END IF;
END $$;
