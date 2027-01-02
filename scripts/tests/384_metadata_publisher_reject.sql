\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=1162;
\set undo384metadata false
\ir ../../sql/data/384_metadata.inc
ROLLBACK;
