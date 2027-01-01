\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=1090;
\set undo373metadata false
\ir ../../sql/data/373_metadata.inc
ROLLBACK;
