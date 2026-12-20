-- 2026 jury report p181. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 872 AS fragment, 1063 AS dest, 362 AS line, 361 AS neighbor, 2 AS qty,
 'Hermann' AS spill, 'RIDEAU F.' AS credit, 'Exercices de calcul différentiel' AS title;
\ir repair.inc

\ir check.inc
