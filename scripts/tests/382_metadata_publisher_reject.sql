\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Dunod' WHERE book_id=1306;
\set undo382metadata false
\ir ../../sql/data/382_metadata.inc
ROLLBACK;
