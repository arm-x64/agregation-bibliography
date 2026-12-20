-- 2026 jury report p164. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 603 AS fragment, 1043 AS dest, 137 AS line, 136 AS neighbor, 2 AS qty,
 'Dunod' AS spill, 'DELCOURT J.' AS credit, 'Théorie des groupes' AS title;
\ir repair.inc

\ir check.inc
