\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Cassini' WHERE book_id=272;
\set undo375metadata false
\ir ../../sql/data/375_metadata.inc
ROLLBACK;
