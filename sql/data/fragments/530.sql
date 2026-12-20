-- 2026 jury report p159. Run once after 10_ocr.sql.
\set ON_ERROR_STOP on
BEGIN;
CREATE TEMP TABLE decision ON COMMIT DROP AS SELECT
 530 AS fragment, 1033 AS dest, 69 AS line, 68 AS neighbor, 1 AS qty,
 'Pearson Education' AS spill, 'BOUALEM H.; BROUZET J.C.; ELSNER B.; KACZMAREK L.' AS credit, 'Mathématique L1' AS title;
\ir repair.inc

\ir check.inc
