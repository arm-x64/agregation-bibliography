\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=538;
\set undo416metadata false
\ir ../../sql/data/416_metadata.inc
ROLLBACK;
