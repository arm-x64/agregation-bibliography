\set ON_ERROR_STOP on
\set undo333subjects false
BEGIN;
\ir 333_subjects.inc
ROLLBACK;
