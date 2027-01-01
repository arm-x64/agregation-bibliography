\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=263;
\set undo376metadata false
\ir ../../sql/data/376_metadata.inc
ROLLBACK;
