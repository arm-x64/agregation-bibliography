\set ON_ERROR_STOP on
\set undo420metadata false
BEGIN;
\ir 420_metadata.inc
ROLLBACK;
