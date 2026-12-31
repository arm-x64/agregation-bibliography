-- Each fixture runs in the same transaction as the operation expected to fail.
\set ON_ERROR_STOP on
BEGIN;
\if :apply
 UPDATE public.book_record SET isbn='0-8176-4393-1' WHERE book_id=788;
 \ir ../../sql/data/329_apply.inc
\else
 \if :source
  UPDATE public.import_row SET raw_data=raw_data-'controle'
  WHERE import_row_id IN (SELECT import_row_id FROM public.book_source WHERE book_id=3213);
 \elif :missing
  DELETE FROM public.book_author WHERE book_id=3212 AND position=2;
 \elif :extra
  INSERT INTO public.book_source SELECT 788,import_row_id FROM public.book_source WHERE book_id=3214;
 \elif :shared
  INSERT INTO public.book_author (book_id,author_id,position) VALUES (788,1251,3);
 \elif :edge
  INSERT INTO public.dependency VALUES (3214,3211,'RECOMMENDED',NULL);
 \else
  UPDATE public.book_record SET notes='later correction' WHERE book_id=3211;
 \endif
 \ir ../../sql/data/329_manifest.inc
 \ir ../../sql/data/329_check.inc
\endif
ROLLBACK;
