\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=80;
\set undo417metadata false
\ir ../../sql/data/417_metadata.inc
ROLLBACK;
