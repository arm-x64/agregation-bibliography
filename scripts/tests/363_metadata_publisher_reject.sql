\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=400;
\set undo363metadata false
\ir ../../sql/data/363_metadata.inc
ROLLBACK;
