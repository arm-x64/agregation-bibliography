\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=762;
\set undo391metadata false
\ir ../../sql/data/391_metadata.inc
ROLLBACK;
