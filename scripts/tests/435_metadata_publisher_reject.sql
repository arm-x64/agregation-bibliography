\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=531;
\set undo435metadata false
\ir ../../sql/data/435_metadata.inc
ROLLBACK;
