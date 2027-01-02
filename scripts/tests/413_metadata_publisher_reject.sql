\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=1250;
\set undo413metadata false
\ir ../../sql/data/413_metadata.inc
ROLLBACK;
