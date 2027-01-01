\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=971;
\set undo372metadata false
\ir ../../sql/data/372_metadata.inc
ROLLBACK;
