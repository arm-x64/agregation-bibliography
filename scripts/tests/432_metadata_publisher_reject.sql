\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=63;
\set undo432metadata false
\ir ../../sql/data/432_metadata.inc
ROLLBACK;
