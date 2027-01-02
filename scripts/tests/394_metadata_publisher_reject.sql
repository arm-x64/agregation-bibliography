\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=61;
\set undo394metadata false
\ir ../../sql/data/394_metadata.inc
ROLLBACK;
