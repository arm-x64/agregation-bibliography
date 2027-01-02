\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=2217;
\set undo426metadata false
\ir ../../sql/data/426_metadata.inc
ROLLBACK;
