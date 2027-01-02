\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=761;
\set undo406metadata false
\ir ../../sql/data/406_metadata.inc
ROLLBACK;
