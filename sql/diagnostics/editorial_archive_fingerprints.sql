SELECT 'book_record', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY book_id),'')) FROM book_record x
UNION ALL SELECT 'authors', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY author_id),'')) FROM authors x
UNION ALL SELECT 'book_author', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY book_id,position),'')) FROM book_author x
UNION ALL SELECT 'import_row', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY import_row_id),'')) FROM import_row x
UNION ALL SELECT 'book_source', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY book_id,import_row_id),'')) FROM book_source x
UNION ALL SELECT 'book_availability', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY book_id,location_id),'')) FROM book_availability x
UNION ALL SELECT 'dependency', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY book_id,prerequisite_id),'')) FROM dependency x
UNION ALL SELECT 'editorial_reference_archive', count(*), md5(coalesce(string_agg(to_jsonb(x)::text,E'\n' ORDER BY retired_book_id),'')) FROM editorial_reference_archive x
ORDER BY 1;
