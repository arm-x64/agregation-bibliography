\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=192;
\set undo434metadata false
\ir ../../sql/data/434_metadata.inc
ROLLBACK;
