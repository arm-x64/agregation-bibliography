\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=292;
\set undo401metadata false
\ir ../../sql/data/401_metadata.inc
ROLLBACK;
