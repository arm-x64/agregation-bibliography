\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=1161;
\set undo396metadata false
\ir ../../sql/data/396_metadata.inc
ROLLBACK;
