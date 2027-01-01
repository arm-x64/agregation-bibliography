\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=1823;
\set undo369metadata false
\ir ../../sql/data/369_metadata.inc
ROLLBACK;
