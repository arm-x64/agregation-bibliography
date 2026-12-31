-- Compare complete old rows even while the additions are present.
\set ON_ERROR_STOP on
CREATE TEMP TABLE old_records AS TABLE public.book_record;
CREATE TEMP TABLE old_books AS TABLE public.book;
CREATE TEMP TABLE old_authors AS TABLE public.authors;
CREATE TEMP TABLE old_links AS TABLE public.book_author;
CREATE TEMP TABLE old_batches AS TABLE public.import_batch;
CREATE TEMP TABLE old_rows AS TABLE public.import_row;
CREATE TEMP TABLE old_sources AS TABLE public.book_source;
\ir ../../sql/data/329_candidates.sql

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

 IF (SELECT count(*) FROM public.import_batch) <> 45 OR EXISTS (
   VALUES
    (3211,'Z50','1','9781118434413','Howard ANTON; Chris RORRES','11e édition',2014),
    (3212,'Z58','6','9781111827069','Dennis G. ZILL; Warren S. WRIGHT; Michael R. CULLEN','8e édition',2013),
    (3213,'L4','9','9780817643935','Tyn MYINT-U; Lokenath DEBNATH','4e édition',2006),
    (3214,'L6','10','9780821868898','Mark A. PINSKY','3e édition',2011)
   EXCEPT
   SELECT book_id,raw_data->>'repere',raw_data->>'ligne_325',isbn,authors,edition_label,publication_year
   FROM public.book b JOIN public.book_source USING(book_id)
   JOIN public.import_row USING(import_row_id) JOIN public.import_batch USING(batch_id)
   WHERE source_filename='editions-329.csv' AND batch_status='IMPORTED'
     AND processing_status='IMPORTED' AND language='en' AND isbn=raw_data->>'isbn_13'
     AND b.notes LIKE '%Édition non précisée%' AND processing_notes LIKE '%/data/drawio/%'
 )
 OR NOT EXISTS (SELECT FROM public.book_book_id_seq WHERE last_value=3214 AND is_called)
 OR NOT EXISTS (SELECT FROM public.authors_author_id_seq WHERE last_value=1251 AND is_called)
 THEN RAISE EXCEPTION 'Incorrect editions, ordered authors, source selection or sequences'; END IF;
END $$;
