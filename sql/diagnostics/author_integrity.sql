-- Compare all table rows except the one editable column.
SELECT count(*), encode(sha256(convert_to(string_agg(v::text, E'\n' ORDER BY v::text),'UTF8')),'hex')
FROM (
 SELECT to_jsonb(b)-'authors' v FROM book b
 UNION ALL SELECT to_jsonb(s) FROM book_source s
 UNION ALL SELECT to_jsonb(a) FROM book_availability a
 UNION ALL SELECT to_jsonb(i) FROM import_row i
 UNION ALL SELECT to_jsonb(t) FROM import_batch t
 UNION ALL SELECT to_jsonb(d) FROM dependency d
 UNION ALL SELECT to_jsonb(l) FROM location l
 UNION ALL SELECT to_jsonb(e) FROM exam e
) catalog;
