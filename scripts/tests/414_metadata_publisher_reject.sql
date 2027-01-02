\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=1817;
\set undo414metadata false
\ir ../../sql/data/414_metadata.inc
ROLLBACK;
