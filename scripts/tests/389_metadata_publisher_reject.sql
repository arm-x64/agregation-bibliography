\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=742;
\set undo389metadata false
\ir ../../sql/data/389_metadata.inc
ROLLBACK;
