\set ON_ERROR_STOP on
\set undo422metadata false
BEGIN;
\ir 422_metadata.inc
ROLLBACK;
