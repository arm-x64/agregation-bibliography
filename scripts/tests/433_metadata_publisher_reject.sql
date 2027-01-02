\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=873;
\set undo433metadata false
\ir ../../sql/data/433_metadata.inc
ROLLBACK;
