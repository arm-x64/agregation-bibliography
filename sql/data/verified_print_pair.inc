CREATE TEMP VIEW merge_plan AS
SELECT keep, ARRAY[retire] AS retire, total, yr, code, reason, false AS prefer_longest, false AS check_shared FROM decision;
\ir merge_reviewed_editions.inc
