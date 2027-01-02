\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=2165;
\set undo422metadata false
\ir ../../sql/data/422_metadata.inc
ROLLBACK;
