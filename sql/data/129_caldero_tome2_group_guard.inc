CREATE TEMP VIEW merge_plan AS
SELECT keep, retire, total, yr, code, reason, true AS prefer_longest, true AS check_shared FROM decision;
\ir merge_reviewed_editions.inc
