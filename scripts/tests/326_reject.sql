-- Each fixture runs in the same transaction as the operation expected to fail.
\set ON_ERROR_STOP on
BEGIN;
\if :apply
 UPDATE public.book_record SET isbn='0-486-67620-X' WHERE book_id=788;
 \ir ../../sql/data/326_apply.inc
\else
 \if :source
  UPDATE public.import_row SET raw_data=raw_data-'source_edition'
  WHERE import_row_id IN (SELECT import_row_id FROM public.book_source WHERE book_id=3209);
 \elif :missing
  DELETE FROM public.book_author WHERE book_id=3206 AND position=2;
 \elif :extra
  INSERT INTO public.book_source SELECT 788,import_row_id FROM public.book_source WHERE book_id=3210;
 \elif :shared
  INSERT INTO public.book_author (book_id,author_id,position) VALUES (788,1243,3);
 \else
  UPDATE public.book_record SET notes='later correction' WHERE book_id=3208;
 \endif
 \ir ../../sql/data/326_manifest.inc
 \ir ../../sql/data/326_check.inc
\endif
ROLLBACK;
