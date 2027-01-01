\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=3167;
\set undo370metadata false
\ir ../../sql/data/370_metadata.inc
ROLLBACK;
