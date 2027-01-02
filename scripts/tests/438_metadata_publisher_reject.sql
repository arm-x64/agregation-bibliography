\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=497;
\set undo438metadata false
\ir ../../sql/data/438_metadata.inc
ROLLBACK;
