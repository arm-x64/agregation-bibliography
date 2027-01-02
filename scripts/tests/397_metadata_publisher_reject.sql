\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=54;
\set undo397metadata false
\ir ../../sql/data/397_metadata.inc
ROLLBACK;
