\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=898;
\set undo412metadata false
\ir ../../sql/data/412_metadata.inc
ROLLBACK;
