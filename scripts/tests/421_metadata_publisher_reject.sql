\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=611;
\set undo421metadata false
\ir ../../sql/data/421_metadata.inc
ROLLBACK;
