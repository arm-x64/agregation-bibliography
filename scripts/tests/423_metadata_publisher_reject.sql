\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=1593;
\set undo423metadata false
\ir ../../sql/data/423_metadata.inc
ROLLBACK;
