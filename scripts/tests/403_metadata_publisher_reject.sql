\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=546;
\set undo403metadata false
\ir ../../sql/data/403_metadata.inc
ROLLBACK;
