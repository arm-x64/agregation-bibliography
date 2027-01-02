\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=791;
\set undo387metadata false
\ir ../../sql/data/387_metadata.inc
ROLLBACK;
