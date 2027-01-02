\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=1594;
\set undo424metadata false
\ir ../../sql/data/424_metadata.inc
ROLLBACK;
