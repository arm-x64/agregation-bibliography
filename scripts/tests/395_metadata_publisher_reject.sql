\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=307;
\set undo395metadata false
\ir ../../sql/data/395_metadata.inc
ROLLBACK;
