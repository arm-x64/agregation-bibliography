\set ON_ERROR_STOP on
\set undo404metadata true
BEGIN;
\ir 404_metadata.inc
COMMIT;
