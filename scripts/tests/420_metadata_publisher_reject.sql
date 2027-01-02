\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=2125;
\set undo420metadata false
\ir ../../sql/data/420_metadata.inc
ROLLBACK;
