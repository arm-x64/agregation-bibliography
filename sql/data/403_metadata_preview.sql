\set ON_ERROR_STOP on
\set undo403metadata false
BEGIN;
\ir 403_metadata.inc
ROLLBACK;
