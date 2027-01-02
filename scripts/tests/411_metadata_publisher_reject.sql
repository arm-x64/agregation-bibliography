\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=9;
\set undo411metadata false
\ir ../../sql/data/411_metadata.inc
ROLLBACK;
