\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=783;
\set undo419metadata false
\ir ../../sql/data/419_metadata.inc
ROLLBACK;
