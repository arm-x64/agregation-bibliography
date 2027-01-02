\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=2425;
\set undo428metadata false
\ir ../../sql/data/428_metadata.inc
ROLLBACK;
