\set ON_ERROR_STOP on
\set undo404metadata false
BEGIN;
\ir 404_metadata.inc
ROLLBACK;
