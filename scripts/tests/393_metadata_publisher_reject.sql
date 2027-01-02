\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=455;
\set undo393metadata false
\ir ../../sql/data/393_metadata.inc
ROLLBACK;
