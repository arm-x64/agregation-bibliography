-- 2026 jury report p180. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 855 AS fragment, 3049 AS dest, 350 AS line, 349 AS neighbor, 1 AS qty,
 'QUEFFELEC M.. Calvage & Mounet' AS spill, 'QUEFFÉLEC H.' AS credit, 'Analyse complexe et applications' AS title;
\ir repair.inc

\ir check.inc
