\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=559;
\set undo407metadata false
\ir ../../sql/data/407_metadata.inc
ROLLBACK;
