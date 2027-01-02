\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=223;
\set undo399metadata false
\ir ../../sql/data/399_metadata.inc
ROLLBACK;
