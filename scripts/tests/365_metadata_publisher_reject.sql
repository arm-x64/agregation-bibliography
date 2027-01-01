\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=2983;
\set undo365metadata false
\ir ../../sql/data/365_metadata.inc
ROLLBACK;
