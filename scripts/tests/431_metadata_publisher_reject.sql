\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=1318;
\set undo431metadata false
\ir ../../sql/data/431_metadata.inc
ROLLBACK;
