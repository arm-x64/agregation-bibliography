\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=318;
\set undo378metadata false
\ir ../../sql/data/378_metadata.inc
ROLLBACK;
