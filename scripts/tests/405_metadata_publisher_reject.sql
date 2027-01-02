\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=228;
\set undo405metadata false
\ir ../../sql/data/405_metadata.inc
ROLLBACK;
