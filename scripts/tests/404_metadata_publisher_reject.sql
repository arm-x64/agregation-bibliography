\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=200;
\set undo404metadata false
\ir ../../sql/data/404_metadata.inc
ROLLBACK;
