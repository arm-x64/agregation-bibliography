\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Dunod' WHERE book_id=2199;
\set undo379metadata false
\ir ../../sql/data/379_metadata.inc
ROLLBACK;
