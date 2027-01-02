\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=2237;
\set undo392metadata false
\ir ../../sql/data/392_metadata.inc
ROLLBACK;
