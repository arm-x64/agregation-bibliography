\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Dunod' WHERE book_id=2224;
\set undo381metadata false
\ir ../../sql/data/381_metadata.inc
ROLLBACK;
