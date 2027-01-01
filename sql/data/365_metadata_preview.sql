\set ON_ERROR_STOP on
\set undo365metadata false
BEGIN;
\ir 365_metadata.inc
ROLLBACK;
