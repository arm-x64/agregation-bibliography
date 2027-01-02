\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=739;
\set undo388metadata false
\ir ../../sql/data/388_metadata.inc
ROLLBACK;
