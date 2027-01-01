\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=1149;
\set undo366metadata false
\ir ../../sql/data/366_metadata.inc
ROLLBACK;
