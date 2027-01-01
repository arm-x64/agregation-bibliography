\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=1822;
\set undo377metadata false
\ir ../../sql/data/377_metadata.inc
ROLLBACK;
