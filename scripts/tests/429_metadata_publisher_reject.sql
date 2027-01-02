\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=490;
\set undo429metadata false
\ir ../../sql/data/429_metadata.inc
ROLLBACK;
