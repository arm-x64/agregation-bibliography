\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=369;
\set undo402metadata false
\ir ../../sql/data/402_metadata.inc
ROLLBACK;
