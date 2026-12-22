BEGIN READ ONLY;
SET LOCAL TIME ZONE 'UTC';
SELECT format(
  'SELECT %L, count(*), md5(coalesce(string_agg(to_jsonb(t)::text, chr(10) ORDER BY to_jsonb(t)::text COLLATE "C"),'''')) FROM (SELECT %s FROM %I.%I) t',
  relname, CASE WHEN relkind = 'S' THEN 'last_value, is_called' ELSE '*' END, nspname, relname)
FROM pg_class JOIN pg_namespace ON pg_namespace.oid = relnamespace
WHERE nspname = 'public' AND (relkind IN ('r','S') OR relname = 'book')
ORDER BY relname COLLATE "C"
\gexec
COMMIT;
