\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=563;
\set undo415metadata false
\ir ../../sql/data/415_metadata.inc
ROLLBACK;
