\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=2505;
\set undo427metadata false
\ir ../../sql/data/427_metadata.inc
ROLLBACK;
