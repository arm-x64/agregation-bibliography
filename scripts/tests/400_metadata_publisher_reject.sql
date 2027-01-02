\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=371;
\set undo400metadata false
\ir ../../sql/data/400_metadata.inc
ROLLBACK;
