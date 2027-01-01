\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=228;
\set undo371metadata false
\ir ../../sql/data/371_metadata.inc
ROLLBACK;
