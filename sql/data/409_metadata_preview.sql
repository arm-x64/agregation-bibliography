\set ON_ERROR_STOP on
\set undo409metadata false
BEGIN;
\ir 409_metadata.inc
ROLLBACK;
