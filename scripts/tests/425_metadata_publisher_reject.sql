\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher=COALESCE(publisher,'')||' [test]' WHERE book_id=1730;
\set undo425metadata false
\ir ../../sql/data/425_metadata.inc
ROLLBACK;
