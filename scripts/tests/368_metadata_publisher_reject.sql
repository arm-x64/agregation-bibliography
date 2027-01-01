\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=1377;
\set undo368metadata false
\ir ../../sql/data/368_metadata.inc
ROLLBACK;
