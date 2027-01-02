\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=28;
\set undo437metadata false
\ir ../../sql/data/437_metadata.inc
ROLLBACK;
