\set ON_ERROR_STOP on
BEGIN;
UPDATE public.book_record SET publisher='Vuibert' WHERE book_id=484;
\set undo409metadata false
\ir ../../sql/data/409_metadata.inc
ROLLBACK;
