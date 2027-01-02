\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=170;
\set undo436metadata false
\ir ../../sql/data/436_metadata.inc
ROLLBACK;
