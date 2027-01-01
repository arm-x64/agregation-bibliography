\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Dunod' WHERE book_id=188;
\set undo380metadata false
\ir ../../sql/data/380_metadata.inc
ROLLBACK;
