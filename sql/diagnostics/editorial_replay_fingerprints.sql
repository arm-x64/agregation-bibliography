SELECT
 (SELECT md5(coalesce(string_agg(jsonb_build_array(import_row_id,raw_data)::text,E'\n' ORDER BY import_row_id),'')) FROM import_row) AS raw_hash,
 (SELECT md5(coalesce(string_agg(to_jsonb(h)::text,E'\n' ORDER BY book_id,location_id),'')) FROM book_availability h) AS holdings_hash,
 (SELECT md5(coalesce(string_agg(to_jsonb(d)::text,E'\n' ORDER BY book_id,prerequisite_id),'')) FROM dependency d) AS dependencies_hash;
SELECT (SELECT count(*) FROM book_record) AS books,
       (SELECT count(*) FROM import_row) AS source_rows,
       (SELECT count(*) FROM book_source) AS source_links,
       (SELECT count(*) FROM book_availability) AS holdings;
