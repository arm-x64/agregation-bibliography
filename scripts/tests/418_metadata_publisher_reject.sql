\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=25;
\set undo418metadata false
\ir ../../sql/data/418_metadata.inc
ROLLBACK;
