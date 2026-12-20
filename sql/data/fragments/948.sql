-- 2026 jury report p187. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 948 AS fragment, 1086 AS dest, 436 AS line, 435 AS neighbor, 1 AS qty,
 'Academic Press' AS spill, 'WILF H.' AS credit, 'Generatingfunctionology' AS title;
\ir repair.inc

\ir check.inc
