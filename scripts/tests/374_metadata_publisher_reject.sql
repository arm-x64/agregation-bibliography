\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=200;
\set undo374metadata false
\ir ../../sql/data/374_metadata.inc
ROLLBACK;
