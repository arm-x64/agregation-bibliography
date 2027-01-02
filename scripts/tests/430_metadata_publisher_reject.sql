\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=183;
\set undo430metadata false
\ir ../../sql/data/430_metadata.inc
ROLLBACK;
